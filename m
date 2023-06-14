From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] windmill: fix build
Date: Wed, 14 Jun 2023 23:33:45 +0000
Message-ID: <237849.patch.be13776b10dd@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/be13776b10dd64fc37c2262051552e2fad523b61
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/windmill/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/windmill/default.nix b/pkgs/servers/windmill/default.nix
index db154ec8ffba..b02772950c8e 100644
--- a/pkgs/servers/windmill/default.nix
+++ b/pkgs/servers/windmill/default.nix
@@ -19,6 +19,7 @@
 , rustfmt
 , stdenv
 , swagger-cli
+, zstd
 }:
 
 let
@@ -103,7 +104,7 @@ rustPlatform.buildRustPackage {
       --replace '"/bin/bash"' '"${bash}/bin/bash"'
   '';
 
-  buildInputs = [ openssl rustfmt lld ];
+  buildInputs = [ openssl rustfmt lld zstd ];
 
   nativeBuildInputs = [ pkg-config makeWrapper swagger-cli ];
 
