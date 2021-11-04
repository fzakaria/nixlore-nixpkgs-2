From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mdbook-plantuml: fix editorconfig lint; rm dup lib inputs
Date: Thu, 04 Nov 2021 10:13:48 +0000
Message-ID: <144594.patch.b79c2bfd9925@nixpkgs.nixlore.dev>
In-Reply-To: <144594@nixpkgs.nixlore.dev>
References: <144594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144594/commits/b79c2bfd9925a3554d7bbebcd87d43e2b89a2478
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdbook-plantuml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/mdbook-plantuml/default.nix b/pkgs/tools/text/mdbook-plantuml/default.nix
index db30bccc5160..3580c362afac 100644
--- a/pkgs/tools/text/mdbook-plantuml/default.nix
+++ b/pkgs/tools/text/mdbook-plantuml/default.nix
@@ -14,8 +14,8 @@ rustPlatform.buildRustPackage rec {
   cargoSha256 = "0xi14k86ym3rfz6901lmj444y814m7vp90bwsyjmcph3hdv6mjp0";
 
   nativeBuildInputs = [ pkg-config ];
-  
-  buildInputs = [ openssl openssl.dev libiconv ]
+
+  buildInputs = [ openssl.dev ]
     ++ (lib.optionals stdenv.isDarwin
       [ darwin.apple_sdk.frameworks.CoreServices ]);
 
