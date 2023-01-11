From: "Allen Short" <ashort@mozilla.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-language-server: include typescript
Date: Wed, 11 Jan 2023 16:32:16 +0000
Message-ID: <210226.patch.0dee0eec6aaa@nixpkgs.nixlore.dev>
In-Reply-To: <210226@nixpkgs.nixlore.dev>
References: <210226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210226/commits/0dee0eec6aaa6c8dcff19bb1408f6cc1800dd3d7
X-GitHub-Login: alteckclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This became a hard dependency in 2.2.0.

Fixes #210051.
---
 pkgs/development/node-packages/overrides.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 29a496a08c77..263c343a03f2 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -561,8 +561,7 @@ final: prev: {
   typescript-language-server = prev.typescript-language-server.override {
     nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
     postInstall = ''
-      wrapProgram "$out/bin/typescript-language-server" \
-        --suffix PATH : ${lib.makeBinPath [ final.typescript ]}
+      ${pkgs.xorg.lndir}/bin/lndir ${final.typescript} $out
     '';
   };
 
