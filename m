From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] indicator-sound-switcher: etc
Date: Thu, 25 Nov 2021 20:45:38 +0000
Message-ID: <147413.patch.d1c5d1a03c44@nixpkgs.nixlore.dev>
In-Reply-To: <147413@nixpkgs.nixlore.dev>
References: <147413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147413/commits/d1c5d1a03c446e5b621f65ef96a99c158d1f9de8
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requested changes
---
 .../indicator-sound-switcher/default.nix      | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/audio/indicator-sound-switcher/default.nix b/pkgs/applications/audio/indicator-sound-switcher/default.nix
index 72d765c8fbc7..ae786757c125 100644
--- a/pkgs/applications/audio/indicator-sound-switcher/default.nix
+++ b/pkgs/applications/audio/indicator-sound-switcher/default.nix
@@ -1,6 +1,6 @@
 { python3Packages
 , lib
-, fetchurl
+, fetchFromGitHub
 , perlPackages
 , gettext
 , gtk3
@@ -14,16 +14,15 @@
 }:
 
 let
-  name = "indicator-sound-switcher";
-  version = "2.3.6";
 in
-python3Packages.buildPythonApplication {
-#python3Packages.buildPythonPackage {
-  pname = name;
-  inherit version;
-  src = fetchurl {
-    url = "https://github.com/yktoo/${name}/archive/v${version}.tar.gz";
-    sha256 = "sha256:0xrywmppzrr4x6hhlsgrhbh516djzb04ms717vfbpycy7316arvr";
+python3Packages.buildPythonApplication rec {
+  pname = "indicator-sound-switcher";
+  version = "2.3.6";
+  src = fetchFromGitHub {
+    owner = "yktoo";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "APU8Y0xUhRd9RbMSG9TD0TBvFLu/VlLGauf56z8gZDw=";
   };
 
   nativeBuildInputs = [
