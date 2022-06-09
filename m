From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] optionally propagate beets package in beetsPackages.beetcamp
Date: Thu, 09 Jun 2022 01:48:11 +0000
Message-ID: <176978.patch.95e6b2b55773@nixpkgs.nixlore.dev>
In-Reply-To: <176978@nixpkgs.nixlore.dev>
References: <176978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176978/commits/95e6b2b5577304d4ae3cb52315421140d1707258
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If beets is propagated while it is acting as a plugin, the parent
beets' files will not appear in the final package; if beets is not
propagated, beetcamp cli won't work.

This feels like an anti-pattern to me but I think it works? I'm not
sure if these packages will conflict in a system profile though.
---
 pkgs/tools/audio/beets/plugins/beetcamp.nix | 11 +++++++++--
 pkgs/top-level/all-packages.nix             |  1 +
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/beetcamp.nix b/pkgs/tools/audio/beets/plugins/beetcamp.nix
index 9d92fd06a07b..ad4fec790764 100644
--- a/pkgs/tools/audio/beets/plugins/beetcamp.nix
+++ b/pkgs/tools/audio/beets/plugins/beetcamp.nix
@@ -1,4 +1,10 @@
-{ lib, fetchFromGitHub, beets, python3Packages }:
+{ lib,
+  fetchFromGitHub,
+  python3Packages,
+  beets,
+
+  propagateBeets ? false
+}:
 
 python3Packages.buildPythonApplication {
   pname = "beets-beetcamp";
@@ -13,7 +19,8 @@ python3Packages.buildPythonApplication {
 
   format = "pyproject";
 
-  propagatedBuildInputs = with python3Packages; [ setuptools poetry requests cached-property pycountry dateutil ordered-set ];
+  propagatedBuildInputs = with python3Packages; [ setuptools poetry requests cached-property pycountry dateutil ordered-set ]
+                                                ++ (lib.optional propagateBeets [ beets ]);
 
   checkInputs = with python3Packages; [
     # pytestCheckHook
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcf088595606..ecfbbcd3262a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4523,6 +4523,7 @@ with pkgs;
 
   beetsPackages = lib.recurseIntoAttrs (callPackage ../tools/audio/beets { });
   inherit (beetsPackages) beets beets-unstable;
+  beetcamp = beetsPackages.beetcamp.override({propagateBeets = true;});
 
   bento4 = callPackage ../tools/video/bento4 { };
 
