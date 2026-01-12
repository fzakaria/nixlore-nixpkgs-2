From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Mon, 12 Jan 2026 22:53:57 +0000
Message-ID: <195231.rc2684170964@nixpkgs.nixlore.dev>
In-Reply-To: <195231.rc2678010764@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev> <195231.rc2678010764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#discussion_r2684170964
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix

```patch
diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
index 00207debc0e2..0e478625d529 100644
--- a/pkgs/by-name/vi/vikunja-desktop/package.nix
+++ b/pkgs/by-name/vi/vikunja-desktop/package.nix
@@ -4,10 +4,12 @@
   makeWrapper,
   makeDesktopItem,
   pnpm,
+  pnpmConfigHook,
   nodejs,
   electron,
   unstableGitUpdater,
   fetchFromGitHub,
+  fetchPnpmDeps,
   vikunja,
 }:
 
@@ -29,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/desktop";
   pnpmInstallFlags = [ "--shamefully-hoist" ];
 
-  pnpmDeps = pnpm.fetchDeps {
+  pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
       pname
       version
@@ -48,7 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     nodejs
-    pnpm.configHook
+    pnpm
+    pnpmConfigHook
     vikunja.passthru.frontend
   ];
 ```

Works for me after a rebase.
