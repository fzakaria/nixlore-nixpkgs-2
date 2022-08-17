From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Update pkgs/servers/matrix-hebbot/default.nix
Date: Wed, 17 Aug 2022 22:05:43 +0000
Message-ID: <187178.patch.b4cfe34a5747@nixpkgs.nixlore.dev>
In-Reply-To: <187178@nixpkgs.nixlore.dev>
References: <187178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187178/commits/b4cfe34a5747873c0557e56826e86656f6b5d223
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/matrix-hebbot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/matrix-hebbot/default.nix b/pkgs/servers/matrix-hebbot/default.nix
index a43dc93ed1ce..ebda62a2411a 100644
--- a/pkgs/servers/matrix-hebbot/default.nix
+++ b/pkgs/servers/matrix-hebbot/default.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
   cargoSha256 = "sha256-ZNETA2JUZCS8/a2oeF+JCGVKbzeyhp51D0BmBTPToOw=";
 
   nativeBuildInputs = [ pkg-config cmake ] ++
-    lib.optionals (stdenv.isDarwin && !withSecurity) [ autoconf automake ];
+    lib.optionals stdenv.isDarwin [ autoconf automake ];
 
   buildInputs = [ openssl ] ++ lib.optional (stdenv.isDarwin && withSecurity) Security;
 
