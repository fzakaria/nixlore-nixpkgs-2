From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrazer-daemon: do not install twice
Date: Sun, 13 Aug 2023 00:08:30 +0000
Message-ID: <248800.patch.fa8fe58eb0b8@nixpkgs.nixlore.dev>
In-Reply-To: <248800@nixpkgs.nixlore.dev>
References: <248800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248800/commits/fa8fe58eb0b8f3a3f583504caa05ae3f9780db3e
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openrazer/common.nix |  1 +
 pkgs/development/python-modules/openrazer/daemon.nix | 10 ++++------
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/openrazer/common.nix b/pkgs/development/python-modules/openrazer/common.nix
index ff67aa88a5bf..d62c8450cda4 100644
--- a/pkgs/development/python-modules/openrazer/common.nix
+++ b/pkgs/development/python-modules/openrazer/common.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 }: rec {
   version = "3.5.1";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "openrazer";
diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
index 31fbdc462682..622917e8a3e7 100644
--- a/pkgs/development/python-modules/openrazer/daemon.nix
+++ b/pkgs/development/python-modules/openrazer/daemon.nix
@@ -17,15 +17,13 @@ let
   common = import ./common.nix { inherit lib fetchFromGitHub; };
 in
 buildPythonPackage (common // {
-  pname = "openrazer_daemon";
+  pname = "openrazer-daemon";
 
   disabled = !isPy3k;
 
   outputs = [ "out" "man" ];
 
-  prePatch = ''
-    cd daemon
-  '';
+  sourceRoot = "${common.src.name}/daemon";
 
   postPatch = ''
     substituteInPlace openrazer_daemon/daemon.py --replace "plugdev" "openrazer"
@@ -43,8 +41,8 @@ buildPythonPackage (common // {
     setproctitle
   ];
 
-  postBuild = ''
-    DESTDIR="$out" PREFIX="" make install manpages
+  postInstall = ''
+    DESTDIR="$out" PREFIX="" make manpages install-resources install-systemd
   '';
 
   # no tests run
