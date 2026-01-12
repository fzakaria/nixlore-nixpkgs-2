From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Mon, 12 Jan 2026 23:02:54 +0000
Message-ID: <195231.rc2684187633@nixpkgs.nixlore.dev>
In-Reply-To: <195231.rc2678010764@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev> <195231.rc2678010764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#discussion_r2684187633
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix

Interesting, it starts building for me. Have you pulled latest master from NixOS/nixpkgs, so not your fork?

This is what I did:
```console
nixpkgs ❯ git remote -v
d	git@github.com:gepbird/nixpkgs (fetch)
d	git@github.com:gepbird/nixpkgs (push)
origin	git@github.com:NixOS/nixpkgs (fetch)
origin	git@github.com:NixOS/nixpkgs (push)

nixpkgs ❯ gh pr checkout 195231
From github.com:NixOS/nixpkgs
 * [new ref]                   refs/pull/195231/head -> feature/add-vikunja-desktop

nixpkgs ❯ git fetch origin
From github.com:NixOS/nixpkgs
 * branch                      refs/pull/195231/head -> FETCH_HEAD

nixpkgs ❯ git rebase origin/master
Successfully rebased and updated refs/heads/feature/add-vikunja-desktop.
Switched to branch 'feature/add-vikunja-desktop'

nixpkgs ❯ # make the changes

nixpkgs ❯ git diff
diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
index 00207debc0e2..120528a97b99 100644
--- a/pkgs/by-name/vi/vikunja-desktop/package.nix
+++ b/pkgs/by-name/vi/vikunja-desktop/package.nix
@@ -9,6 +9,7 @@
   unstableGitUpdater,
   fetchFromGitHub,
   vikunja,
+  fetchPnpmDeps,
 }:

 let
@@ -29,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/desktop";
   pnpmInstallFlags = [ "--shamefully-hoist" ];

-  pnpmDeps = pnpm.fetchDeps {
+  pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
       pname
       version

nixpkgs ❯ nix build -f . vikunja-desktop
trace: evaluation warning: pnpm.configHook: The package attribute is deprecated. Use the top-level pnpmConfigHook attribute instead

nixpkgs ❯
```
