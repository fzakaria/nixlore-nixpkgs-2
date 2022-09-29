From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Thu, 29 Sep 2022 20:58:21 +0000
Message-ID: <193580.patch.1dba30800f9c@nixpkgs.nixlore.dev>
In-Reply-To: <193580@nixpkgs.nixlore.dev>
References: <193580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193580/commits/1dba30800f9c80464671bbedd0f0b613e0fc6076
X-GitHub-Login: l0go
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/hashlink/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
index b50426d7e913..1af48cba55ab 100644
--- a/pkgs/development/interpreters/hashlink/default.nix
+++ b/pkgs/development/interpreters/hashlink/default.nix
@@ -18,6 +18,7 @@
 stdenv.mkDerivation rec {
   pname = "hashlink";
   version = "1.12";
+
   src = fetchFromGitHub {
     owner = "HaxeFoundation";
     repo = "hashlink";
@@ -48,6 +49,7 @@ stdenv.mkDerivation rec {
   postFixup = lib.optionalString stdenv.isDarwin ''
     install_name_tool -change libhl.dylib $out/lib/libhl.dylib $out/bin/hl
   '';
+
   meta = with lib; {
     description = "A virtual machine for Haxe";
     homepage = "https://hashlink.haxe.org/";
