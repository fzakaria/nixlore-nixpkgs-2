From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mdbook-plantuml: use openssl
Date: Thu, 04 Nov 2021 10:13:51 +0000
Message-ID: <144594.patch.fe9be25133d3@nixpkgs.nixlore.dev>
In-Reply-To: <144594@nixpkgs.nixlore.dev>
References: <144594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144594/commits/fe9be25133d318c198239b087edc48583c1af06a
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/text/mdbook-plantuml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/mdbook-plantuml/default.nix b/pkgs/tools/text/mdbook-plantuml/default.nix
index 1693767deb6e..0b26bee09538 100644
--- a/pkgs/tools/text/mdbook-plantuml/default.nix
+++ b/pkgs/tools/text/mdbook-plantuml/default.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl.dev ]
+  buildInputs = [ openssl ]
     ++ lib.optionals stdenv.isDarwin [ CoreServices ];
 
   meta = with lib; {
