From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] syncyomi: remove unused lockedEsbuild
Date: Sun, 13 Dec 2026 14:43:59 +0000
Message-ID: <601881.patch.39b93acfde73@nixpkgs.nixlore.dev>
In-Reply-To: <601881@nixpkgs.nixlore.dev>
References: <601881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601881/commits/39b93acfde73eb625f04744eb757aad4120ab78f
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213144359.fheSeAvVfbF2QG8aUwCnkxwXGkq2aOyS2EoJOLG-vYQ@z>

---
 pkgs/by-name/sy/syncyomi/package.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
index 745f57a5e586..c905ac32d4b0 100644
--- a/pkgs/by-name/sy/syncyomi/package.nix
+++ b/pkgs/by-name/sy/syncyomi/package.nix
@@ -9,23 +9,8 @@
   pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
-  esbuild,
   nix-update-script,
 }:
-let
-  lockedEsbuild = esbuild.overrideAttrs (
-    finalAttrs: prevAttrs: {
-      version = "0.21.5";
-      src = fetchFromGitHub {
-        owner = "evanw";
-        repo = "esbuild";
-        tag = "v${finalAttrs.version}";
-        hash = "sha256-FpvXWIlt67G8w3pBKZo/mcp57LunxDmRUaCU/Ne89B8=";
-      };
-      vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
-    }
-  );
-in
 buildGoModule (finalAttrs: {
   pname = "syncyomi";
   version = "1.9.1";
@@ -86,8 +71,6 @@ buildGoModule (finalAttrs: {
         pnpm_11
       ];
 
-      env.ESBUILD_BINARY_PATH = lib.getExe lockedEsbuild;
-
       buildPhase = ''
         runHook preBuild
         pnpm build
