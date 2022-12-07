From: "wackbyte" <wackbyte@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: 0.5.11 -> 0.5.12
Date: Wed, 07 Dec 2022 00:19:01 +0000
Message-ID: <204888.patch.0fe2967175d0@nixpkgs.nixlore.dev>
In-Reply-To: <204888@nixpkgs.nixlore.dev>
References: <204888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204888/commits/0fe2967175d0060b8f2fce8eda7c58d566e64fb2
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index f60c478c6824..f8836f2802c3 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -22,16 +22,16 @@
 , flake8
 
   # python dependencies
+, certifi
 , dbus-python
 , distro
 , evdev
 , lxml
 , pillow
 , pygobject3
+, pypresence
 , pyyaml
 , requests
-, keyring
-, python-magic
 
   # commands that lutris needs
 , xrandr
@@ -84,13 +84,13 @@ let
 in
 buildPythonApplication rec {
   pname = "lutris-original";
-  version = "0.5.11";
+  version = "0.5.12";
 
   src = fetchFromGitHub {
     owner = "lutris";
     repo = "lutris";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-D2qMKYmi5TC8jEAECcz2V0rUrmp5kjXJ5qyW6C4re3w=";
+    sha256 = "sha256-rsiXm7L/M85ot6NrTyy//lMRFlLPJYve9y6Erg9Ugxg=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook ];
@@ -104,20 +104,20 @@ buildPythonApplication rec {
     libnotify
     pango
     webkitgtk
-    python-magic
   ] ++ gstDeps;
 
+  # See `install_requires` in https://github.com/lutris/lutris/blob/master/setup.py
   propagatedBuildInputs = [
-    evdev
+    certifi
+    dbus-python
     distro
+    evdev
     lxml
-    pyyaml
+    pillow
     pygobject3
+    pypresence
+    pyyaml
     requests
-    pillow
-    dbus-python
-    keyring
-    python-magic
   ];
 
   postPatch = ''
