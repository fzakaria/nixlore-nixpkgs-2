From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderhub: pass every npmFlags element to npm prune
Date: Sun, 13 Dec 2026 05:21:18 +0000
Message-ID: <601695.patch.663bbaafc299@nixpkgs.nixlore.dev>
In-Reply-To: <601695@nixpkgs.nixlore.dev>
References: <601695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601695/commits/663bbaafc299983db1940e12efa614190753ea8c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunderhub/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/thunderhub/package.nix b/pkgs/by-name/th/thunderhub/package.nix
index 91da1af56d6e..de31ba997d0b 100644
--- a/pkgs/by-name/th/thunderhub/package.nix
+++ b/pkgs/by-name/th/thunderhub/package.nix
@@ -62,7 +62,7 @@ buildNpmPackage (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    npm prune --omit=dev --ignore-scripts $npmFlags
+    npm prune --omit=dev --ignore-scripts "''${npmFlags[@]}"
 
     # Keep the native addons without their build files and toolchain references.
     find node_modules/{better-sqlite3,secp256k1}/build \
