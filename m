From: "Jeff Labonte" <grimsleepless@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lutris: 0.5.7.1 -> 0.5.8.1
Date: Fri, 18 Dec 2020 03:31:22 +0000
Message-ID: <107130.patch.b1b72887692b@nixpkgs.nixlore.dev>
In-Reply-To: <107130@nixpkgs.nixlore.dev>
References: <107130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107130/commits/b1b72887692b0e25ddde860bae84912ad72bfd29
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index b3a68cffeff1..586879128140 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -22,6 +22,7 @@
 , pyyaml
 , requests
 , keyring
+, python_magic
 
 # commands that lutris needs
 , xrandr
@@ -71,13 +72,13 @@ let
 
 in buildPythonApplication rec {
   pname = "lutris-original";
-  version = "0.5.7.1";
+  version = "0.5.8.1";
 
   src = fetchFromGitHub {
     owner = "lutris";
     repo = "lutris";
     rev = "v${version}";
-    sha256 = "12ispwkbbm5aq263n3bdjmjfkpwplizacnqs2c0wnag4zj4kpm29";
+    sha256 = "1df9wdzk5xwq9i22slgv91m10qv6v9rnj4ykj6rkrv100kwm5gxb";
   };
 
   nativeBuildInputs = [ wrapGAppsHook ];
@@ -94,7 +95,7 @@ in buildPythonApplication rec {
   ] ++ gstDeps;
 
   propagatedBuildInputs = [
-    evdev distro pyyaml pygobject3 requests pillow dbus-python keyring
+    evdev distro pyyaml pygobject3 requests pillow dbus-python keyring python_magic
   ];
 
   # avoid double wrapping
