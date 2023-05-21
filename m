From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ueberzugpp: 2.8.4 -> 2.8.5
Date: Sun, 21 May 2023 19:08:42 +0000
Message-ID: <233286.patch.b388107dd534@nixpkgs.nixlore.dev>
In-Reply-To: <233286@nixpkgs.nixlore.dev>
References: <233286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233286/commits/b388107dd5344389c7f5e6d38cc5a1aec4c678a1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/ueberzugpp/default.nix | 7 +++++--
 pkgs/top-level/all-packages.nix            | 2 +-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/ueberzugpp/default.nix b/pkgs/tools/graphics/ueberzugpp/default.nix
index 8cce38da7899..4229283576e3 100644
--- a/pkgs/tools/graphics/ueberzugpp/default.nix
+++ b/pkgs/tools/graphics/ueberzugpp/default.nix
@@ -16,6 +16,8 @@
 , libsixel
 , microsoft-gsl
 , chafa
+, libuuid
+, libossp_uuid
 , withOpencv ? stdenv.isLinux
 , opencv
 , withX11 ? stdenv.isLinux
@@ -26,13 +28,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ueberzugpp";
-  version = "2.8.4";
+  version = "2.8.5";
 
   src = fetchFromGitHub {
     owner = "jstkdng";
     repo = "ueberzugpp";
     rev = "v${version}";
-    hash = "sha256-XWT6dFZx6kn6BAv7CV0YIiAuKSBOAfZr72gC9zrSxus=";
+    hash = "sha256-WnrKwbh7m84xlKMuixkB8LLw8Pzb8+mZV9cHWiI6cBY=";
   };
 
   # error: no member named 'ranges' in namespace 'std'
@@ -64,6 +66,7 @@ stdenv.mkDerivation rec {
     libsixel
     microsoft-gsl
     chafa
+    (if stdenv.isLinux then libuuid else libossp_uuid)
   ] ++ lib.optionals withOpencv [
     opencv
   ] ++ lib.optionals withX11 [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8dc0a4052c8..3dc841ec8b18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34794,7 +34794,7 @@ with pkgs;
 
   ueberzug = with python3Packages; toPythonApplication ueberzug;
 
-  ueberzugpp = callPackage ../tools/graphics/ueberzugpp { };
+  ueberzugpp = darwin.apple_sdk_11_0.callPackage ../tools/graphics/ueberzugpp { };
 
   uefi-run = callPackage ../tools/virtualization/uefi-run { };
 
