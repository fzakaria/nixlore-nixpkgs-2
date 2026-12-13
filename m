From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etherpad-lite: patch workspace shebangs on darwin
Date: Sun, 13 Dec 2026 20:42:13 +0000
Message-ID: <602017.patch.6e912904478e@nixpkgs.nixlore.dev>
In-Reply-To: <602017@nixpkgs.nixlore.dev>
References: <602017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602017/commits/6e912904478e6b396440ee9ff84e5f4dadb59fcb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etherpad-lite/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
index e51bacb7f0bb..1e0a532520a0 100644
--- a/pkgs/by-name/et/etherpad-lite/package.nix
+++ b/pkgs/by-name/et/etherpad-lite/package.nix
@@ -47,7 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
-    NODE_ENV="production" pnpm run build:etherpad
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # pnpm 12 shims of workspace packages run under /bin/sh, which is bash 3.2 on
+      # Darwin and looks helpers such as sed up in a system path the sandbox hides
+      find . -type d -path "*/node_modules/.bin" -not -path "./node_modules/*" -print0 |
+        while IFS= read -r -d "" dir; do patchShebangs "$dir"; done
+    ''}NODE_ENV="production" pnpm run build:etherpad
     runHook postBuild
   '';
 
