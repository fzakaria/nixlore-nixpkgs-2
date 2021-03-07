From: =?utf-8?q?Jakub_K=C4=85dzio=C5=82ka?= <kuba@kadziolka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] polyml: Use make compiler instead of plain make
Date: Sun, 07 Mar 2021 15:48:37 +0000
Message-ID: <115339.patch.34a506dc2aad@nixpkgs.nixlore.dev>
In-Reply-To: <115339@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339/commits/34a506dc2aadefb73fc638fc8fc4ff0455616690
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'make compiler' results in a fuller bootstrap, such that the behavior of
the resulting binary is consistent with the code. In the Git commit of
PolyML used by Isabelle, using just 'make' manifested by the contents of
the Foreign module going missing.
---
 pkgs/development/compilers/polyml/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
index d2a150334228..eb1689fb1552 100644
--- a/pkgs/development/compilers/polyml/default.nix
+++ b/pkgs/development/compilers/polyml/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
     "--with-gmp"
   ];
 
+  buildFlags = [ "compiler" ];
+
   src = fetchFromGitHub {
     owner = "polyml";
     repo = "polyml";
