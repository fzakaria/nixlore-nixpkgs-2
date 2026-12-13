From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cspell: patch workspace shebangs on darwin
Date: Sun, 13 Dec 2026 20:42:12 +0000
Message-ID: <602017.patch.399c94a7135a@nixpkgs.nixlore.dev>
In-Reply-To: <602017@nixpkgs.nixlore.dev>
References: <602017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602017/commits/399c94a7135a1ca0184f5cafbe5bbc6982fc167a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/cspell/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/cspell/package.nix b/pkgs/by-name/cs/cspell/package.nix
index 175643ee5ae6..f3d33e3cae2a 100644
--- a/pkgs/by-name/cs/cspell/package.nix
+++ b/pkgs/by-name/cs/cspell/package.nix
@@ -50,7 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
-
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # pnpm 12 shims of workspace packages run under /bin/sh, which is bash 3.2 on
+      # Darwin and looks helpers such as sed up in a system path the sandbox hides
+      find . -type d -path "*/node_modules/.bin" -not -path "./node_modules/*" -print0 |
+        while IFS= read -r -d "" dir; do patchShebangs "$dir"; done
+    ''}
     # Build the internal tsdown config first, upstream does it in a postinstall script
     pnpm --filter "@internal/tsdown" build
     pnpm --filter "cspell..." build
