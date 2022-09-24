From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ntfy: restructure to be a Python package
Date: Sat, 24 Sep 2022 17:01:46 +0000
Message-ID: <192793.patch.28d4997c3d7d@nixpkgs.nixlore.dev>
In-Reply-To: <192793@nixpkgs.nixlore.dev>
References: <192793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192793/commits/28d4997c3d7d2d7c461f3a7a993a4978de933dff
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows us to access ntfy built with a specific Python interpreter
more easily (and thus swapping the Python interpreter uses).

This also splits out the things which are ntfy optional dependencies so
that they can be disabled - in particular, sleekxmpp is broken on Darwin
and because of the way the package is designed at the moment it isn't
possible to turn it off.

e.g. this allows you to use ntfy with python3.10 as long as you disable
XMPP support.
---
 pkgs/tools/misc/ntfy/default.nix   | 41 ++++++++++++++++++++----------
 pkgs/top-level/all-packages.nix    |  2 +-
 pkgs/top-level/python-packages.nix |  2 ++
 3 files changed, 31 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/misc/ntfy/default.nix b/pkgs/tools/misc/ntfy/default.nix
index 8bee0c304f7f..c068a446a382 100644
--- a/pkgs/tools/misc/ntfy/default.nix
+++ b/pkgs/tools/misc/ntfy/default.nix
@@ -1,16 +1,25 @@
 { lib
-, python39
+, stdenv
+, python
+, buildPythonApplication
+, callPackage
 , fetchFromGitHub
 , fetchpatch
+, requests
+, ruamel-yaml
+, appdirs
+, withXmpp ? !stdenv.isDarwin, sleekxmpp, dnspython
+, withMatrix ? true, matrix-client
+, withSlack ? true, slack-sdk
+, withEmoji ? true, emoji
+, withPid ? true, psutil
+, withDbus ? stdenv.isLinux, dbus-python
+, mock
 }:
 
 let
-  python = python39.override {
-    packageOverrides = self: super: {
-      ntfy-webpush = self.callPackage ./webpush.nix { };
-    };
-  };
-in python.pkgs.buildPythonApplication rec {
+  ntfy-webpush = callPackage ./webpush.nix { };
+in buildPythonApplication rec {
   pname = "ntfy";
   version = "2.7.0";
 
@@ -23,20 +32,26 @@ in python.pkgs.buildPythonApplication rec {
     sha256 = "09f02cn4i1l2aksb3azwfb70axqhn7d0d0vl2r6640hqr74nc1cv";
   };
 
-  checkInputs = with python.pkgs; [
+  checkInputs = [
     mock
   ];
 
-  propagatedBuildInputs = with python.pkgs; [
+  propagatedBuildInputs = [
     requests ruamel-yaml appdirs
+    ntfy-webpush
+  ] ++ (lib.optionals withXmpp [
     sleekxmpp dnspython
+  ]) ++ (lib.optionals withMatrix [
+    matrix-client
+  ]) ++ (lib.optionals withSlack [
+    slack-sdk
+  ]) ++ (lib.optionals withEmoji [
     emoji
+  ]) ++ (lib.optionals withPid [
     psutil
-    matrix-client
+  ]) ++ (lib.optionals withDbus [
     dbus-python
-    ntfy-webpush
-    slack-sdk
-  ];
+  ]);
 
   patches = [
     # Fix Slack integration no longer working.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff3535c7c78d..d0d223d53f46 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9447,7 +9447,7 @@ with pkgs;
   # ntfsprogs are merged into ntfs-3g
   ntfsprogs = pkgs.ntfs3g;
 
-  ntfy = callPackage ../tools/misc/ntfy {};
+  ntfy = python39.pkgs.ntfy;
 
   ntfy-sh = callPackage ../tools/misc/ntfy-sh { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb4600bcaaec..64b8ce936150 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6245,6 +6245,8 @@ in {
 
   ntc-templates = callPackage ../development/python-modules/ntc-templates { };
 
+  ntfy = callPackage ../tools/misc/ntfy { };
+
   ntlm-auth = callPackage ../development/python-modules/ntlm-auth { };
 
   ntplib = callPackage ../development/python-modules/ntplib { };
