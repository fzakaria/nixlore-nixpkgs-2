From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MacOS Big Sur: "can't load .so/.DLL for: libgmp.dylib" when loading integer-gmp in ghci/cabal build (nix-shell)
Date: Tue, 14 Sep 2021 21:15:07 +0000
Message-ID: <137901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137901
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In a `nix-shell`, both `ghci` and `cabal build` fail with `can't load .so/.DLL for: libgmp.dylib`. [Full logs in this gist.](https://gist.github.com/ramirez7/7a5c9d3e3216c383c6c2bd4d18a3cb8a)

However, `nix-build` of the Haskell code in question works fine.

We are on nixpkgs 20.03 ([using this fork that has Big Sur backports](https://github.com/awakesecurity/nixpkgs/tree/awake-20.03)) + GHC 8.6.5. This is legacy software, so bumping nixpkgs to a new version isn't really an option (since that drags forward the Haskell world and causes plenty of breakage..)

### Expected behavior

`ghci` and `cabal build` and the like to work in `nix-shell` the same as they work during a `nix-build`.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixpkgs-21.11pre305747.ab5b6828af2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137901
