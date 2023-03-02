From: "Dmitriy Kholkin" <ataraxiadev@ataraxiadev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waydroid: 1.3.4 -> 1.4.1
Date: Thu, 02 Mar 2023 23:54:12 +0000
Message-ID: <219266.patch.780086959189@nixpkgs.nixlore.dev>
In-Reply-To: <219266@nixpkgs.nixlore.dev>
References: <219266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219266/commits/7800869591895c83c3ef43861c1f225c02693b78
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/waydroid/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
index d01759e8ed69..2cf6e0c47e48 100644
--- a/pkgs/os-specific/linux/waydroid/default.nix
+++ b/pkgs/os-specific/linux/waydroid/default.nix
@@ -11,7 +11,6 @@
 , iproute2
 , iptables
 , util-linux
-, which
 , wrapGAppsHook
 , xclip
 , runtimeShell
@@ -19,14 +18,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "waydroid";
-  version = "1.3.4";
+  version = "1.4.1";
   format = "other";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "sha256-0GBob9BUwiE5cFGdK8AdwsTjTOdc+AIWqUGN/gFfOqI=";
+    sha256 = "sha256-0AkNzMIumvgnVcLKX72E2+Eg54Y9j7tdIYPsroOTLWA=";
   };
 
   buildInputs = [
@@ -39,6 +38,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = with python3Packages; [
+    dbus-python
     gbinder-python
     pyclip
     pygobject3
@@ -63,6 +63,7 @@ python3Packages.buildPythonApplication rec {
 
     wrapPythonProgramsIn $out/lib/waydroid/ "${lib.concatStringsSep " " [
       "$out"
+      python3Packages.dbus-python
       python3Packages.gbinder-python
       python3Packages.pygobject3
       python3Packages.pyclip
@@ -70,15 +71,11 @@ python3Packages.buildPythonApplication rec {
       kmod
       lxc
       util-linux
-      which
       xclip
     ]}"
 
     substituteInPlace $out/lib/waydroid/tools/helpers/*.py \
       --replace '"sh"' '"${runtimeShell}"'
-
-    substituteInPlace $out/share/applications/*.desktop \
-      --replace  "/usr" "$out"
   '';
 
   meta = with lib; {
