From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_sieve-connect:_Don=E2=80=99t_manually_gzip_manpage?=
Date: Thu, 12 Aug 2021 09:47:11 +0000
Message-ID: <133605.patch.56a8ffa91402@nixpkgs.nixlore.dev>
In-Reply-To: <133605@nixpkgs.nixlore.dev>
References: <133605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133605/commits/56a8ffa91402e9051a492cd840ee91a2de5f4cf4
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as advised by @dasJ in https://github.com/NixOS/nixpkgs/pull/133596#discussion_r687514056
---
 pkgs/applications/networking/sieve-connect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sieve-connect/default.nix b/pkgs/applications/networking/sieve-connect/default.nix
index d4866d9f1a41..11a9a4fbc2af 100644
--- a/pkgs/applications/networking/sieve-connect/default.nix
+++ b/pkgs/applications/networking/sieve-connect/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/bin $out/share/man/man1
     install -m 755 sieve-connect $out/bin
-    gzip -c sieve-connect.1 > $out/share/man/man1/sieve-connect.1.gz
+    install -m 644 sieve-connect.1 $out/share/man/man1
 
     wrapProgram $out/bin/sieve-connect \
       --prefix PERL5LIB : "${with perlPackages; makePerlPath [
