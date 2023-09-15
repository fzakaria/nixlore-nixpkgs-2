From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapper-common/utils.bash, gcc: `@file` params are not put back into an `@file` after expansion
Date: Fri, 15 Sep 2023 20:58:06 +0000
Message-ID: <255359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255359
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When a tool uses an `@file` to execute gcc (or any of the gnu linkers) via the wrappers, `expandResponseParams` undoes the `@file` that the tool uses.  For example `hsc2hs` always uses `@file`s to run linkers (see https://github.com/haskell/hsc2hs/blob/5bf5c61e7c6e813d03bc069e17289c574185d41c/src/Common.hs#L37).

But in the wrappers (via `utils.bash`) `expandResponseParams` silently expand `@file`s and re-execs the compiler/linker without the `@file` in the cc/ld wrappers. See https://github.com/NixOS/nixpkgs/blob/7fb1b6096567f4a5e7e5f195396950a77d8d85d7/pkgs/build-support/wrapper-common/utils.bash#L121 For example - the linker only checks `NIX_LD_USE_RESPONSE_FILE` here https://github.com/NixOS/nixpkgs/blob/973d6ebcbf54f7030e10ef10bc0c5e7729cfc973/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L259 even if an `@file` was explicitly requested by the invoking tool.

This results in `E2BIG` for even small `hsc2hs` invocations.

This would seem easy enough to fix - by setting an env var like `NIX_REPONSE_FILE_EXPANDED=1` and also checking that, but it seems to break some packages (like bison and ghc itself though maybe this is fixed on staging).

Related to https://github.com/NixOS/nixpkgs/issues/41340

### Steps To Reproduce
(on `x86_64-linux`) `nix build github:awakesecurity/nixpkgs?ref=reproduce-expand-response-params#haskellPackages.termonad`
See reproducing patch here: https://github.com/awakesecurity/nixpkgs/commit/97fde27b4bf073bc4a6a08c893d1d67c37c20c9e

### Expected behavior
`@file`s should be restored after expanding if the original execution requested it.

### Notify maintainers

@vcunat @Ericson2314 @Synthetica9 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.177, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.15.1`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255359
