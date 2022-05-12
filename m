From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/6]_libmbim:_1.26.2_=E2=86=92_1.26.4?=
Date: Thu, 12 May 2022 19:25:40 +0000
Message-ID: <172742.patch.650b3f97cdd5@nixpkgs.nixlore.dev>
In-Reply-To: <172742@nixpkgs.nixlore.dev>
References: <172742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172742/commits/650b3f97cdd5df699b64adf170058aae6e1771b6
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.freedesktop.org/archives/libmbim-devel/2022-April/001188.html
---
 pkgs/development/libraries/libmbim/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libmbim/default.nix b/pkgs/development/libraries/libmbim/default.nix
index 5a57dfb578de..eb32fca71641 100644
--- a/pkgs/development/libraries/libmbim/default.nix
+++ b/pkgs/development/libraries/libmbim/default.nix
@@ -11,15 +11,15 @@
 
 stdenv.mkDerivation rec {
   pname = "libmbim";
-  version = "1.26.2";
+  version = "1.26.4";
+
+  outputs = [ "out" "dev" "man" ];
 
   src = fetchurl {
     url = "https://www.freedesktop.org/software/libmbim/${pname}-${version}.tar.xz";
-    sha256 = "sha256-EMd79bXrjJK6gOm1GZI62biYNivI4ZKOK8mhfuumSa8=";
+    sha256 = "sha256-9ojOxMRYahdXX14ydEjOYvIADvagfJ5FiYc9SmhWitk=";
   };
 
-  outputs = [ "out" "dev" "man" ];
-
   configureFlags = [
     "--with-udev-base-dir=${placeholder "out"}/lib/udev"
     (lib.enableFeature withIntrospection "introspection")
