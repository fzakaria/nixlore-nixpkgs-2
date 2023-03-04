From: "Matthew Penner" <me@matthewp.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mutagen-compose: 0.16.5 -> 0.17.0
Date: Sat, 04 Mar 2023 19:42:05 +0000
Message-ID: <219554.patch.3af098fec97c@nixpkgs.nixlore.dev>
In-Reply-To: <219554@nixpkgs.nixlore.dev>
References: <219554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219554/commits/3af098fec97c39b4935b822d108714ff09573cad
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mutagen-compose/default.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/mutagen-compose/default.nix b/pkgs/tools/misc/mutagen-compose/default.nix
index 1cd914bec657..d3c460781058 100644
--- a/pkgs/tools/misc/mutagen-compose/default.nix
+++ b/pkgs/tools/misc/mutagen-compose/default.nix
@@ -1,28 +1,38 @@
-{ stdenv, lib, buildGoModule, fetchFromGitHub, fetchzip }:
+{
+  stdenv,
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchzip,
+  # Used to enable SSPL licensed code.
+  withSSPL ? false,
+}:
 
 buildGoModule rec {
   pname = "mutagen-compose";
-  version = "0.16.5";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "mutagen-io";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-Rn3aXwez/WUGpuRvA6lkuECchpYek8KDMh6xzZOV9v0=";
+    sha256 = "sha256-kw+/HG6UfbocWeCoI2Bk/wjL+4lUl7B/OOg/ImYTOQQ=";
   };
 
-  vendorHash = "sha256-EkLeB2zUJkKCWsJxMiYHSDgr0/8X24MT0Jp0nuYebds=";
+  vendorHash = "sha256-A4nLRzgkg8xbODlKyNRg04Qpwd8tUyG44M7zYw1p96U=";
 
   doCheck = false;
 
   subPackages = [ "cmd/mutagen-compose" ];
 
+  tags = [ "mutagencompose" ] ++ lib.optional withSSPL "mutagensspl";
+
   meta = with lib; {
     broken = stdenv.isDarwin;
     description = "Compose with Mutagen integration";
     homepage = "https://mutagen.io/";
     changelog = "https://github.com/mutagen-io/mutagen-compose/releases/tag/v${version}";
     maintainers = [ maintainers.matthewpi ];
-    license = licenses.mit;
+    license = if withSSPL then licenses.sspl else licenses.mit;
   };
 }
