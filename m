From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runzip: enable for Darwin
Date: Fri, 15 Jul 2022 08:59:05 +0000
Message-ID: <181586.patch.ee0389d810f9@nixpkgs.nixlore.dev>
In-Reply-To: <181586@nixpkgs.nixlore.dev>
References: <181586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181586/commits/ee0389d810f9467efb065cf45d57d28dbd300f30
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and works just fine on Darwin, it just needs explicit
libiconv dependency.
---
 pkgs/tools/archivers/runzip/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/archivers/runzip/default.nix b/pkgs/tools/archivers/runzip/default.nix
index c251cfe0dc30..fddf90a5d23c 100644
--- a/pkgs/tools/archivers/runzip/default.nix
+++ b/pkgs/tools/archivers/runzip/default.nix
@@ -1,11 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, libzip, autoreconfHook }:
+{ lib, stdenv, fetchFromGitHub, libzip, libiconv, autoreconfHook }:
 
 stdenv.mkDerivation rec {
   version = "1.4";
   pname = "runzip";
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ libzip ];
+  buildInputs = [ libiconv libzip ];
 
   src = fetchFromGitHub {
     owner = "vlm";
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "A tool to convert filename encoding inside a ZIP archive";
-    license = lib.licenses.bsd2 ;
-    maintainers = [lib.maintainers.raskin];
-    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.raskin ];
+    platforms = lib.platforms.unix;
   };
 }
