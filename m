From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] php.packages.psysh: 0.11.0 -> 0.11.1
Date: Fri, 04 Feb 2022 09:39:43 +0000
Message-ID: <158098.patch.4c8a021ea3eb@nixpkgs.nixlore.dev>
In-Reply-To: <158098@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098/commits/4c8a021ea3eb08be8e477782502bddf0258a45ad
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/psysh/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/php-packages/psysh/default.nix b/pkgs/development/php-packages/psysh/default.nix
index a9a5a007d94d..8b93b6f30220 100644
--- a/pkgs/development/php-packages/psysh/default.nix
+++ b/pkgs/development/php-packages/psysh/default.nix
@@ -1,10 +1,8 @@
 { mkDerivation, fetchurl, makeWrapper, lib, php }:
-let
+
+mkDerivation rec {
   pname = "psysh";
   version = "0.11.1";
-in
-mkDerivation {
-  inherit pname version;
 
   src = fetchurl {
     url = "https://github.com/bobthecow/psysh/releases/download/v${version}/psysh-v${version}.tar.gz";
@@ -16,16 +14,18 @@ mkDerivation {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     tar -xzf $src -C $out/bin
     chmod +x $out/bin/psysh
     wrapProgram $out/bin/psysh --prefix PATH : "${lib.makeBinPath [ php ]}"
+    runHook postInstall
   '';
 
   meta = with lib; {
     description = "PsySH is a runtime developer console, interactive debugger and REPL for PHP.";
+    homepage = "https://github.com/bobthecow/psysh";
     license = licenses.mit;
-    homepage = "https://psysh.org/";
     maintainers = with maintainers; [ caugner ] ++ teams.php.members;
   };
 }
