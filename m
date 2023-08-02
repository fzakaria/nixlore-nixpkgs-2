From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: References to `pkgs` from `~/.config/nixpkgs/config.nix` produce infinite recursion
Date: Wed, 02 Aug 2023 00:44:19 +0000
Message-ID: <246676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246676
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `~/.config/nixpkgs/config.nix` to configure nixpkgs, this file may optionally be a function that takes a single `{ pkgs }:` parameter. This is necessary when adding configuration for `blocklistedLicenses` in order to reference the licenses in question. Example usage:
```nix
{ pkgs }:

{
  blocklistedLicenses = with pkgs.lib.licenses; [ agpl3Only agpl3Plus ];
}
```
As of https://github.com/NixOS/nixpkgs/pull/240433 (darwin.stdenv: Darwin stdenv rework), the reference to `pkgs` within this file produces an infinite recursion error:
```
error:
       … <borked>

         at «none»:0: (source not available)

       … while evaluating a branch condition

         at /Users/lily/Dev/Nix/nixpkgs/pkgs/stdenv/booter.nix:99:7:

           98|     thisStage =
           99|       if args.__raw or false
             |       ^
          100|       then args'

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: infinite recursion encountered

       at /Users/lily/.config/nixpkgs/config.nix:4:30:

            3| {
            4|   blocklistedLicenses = with pkgs.lib.licenses; [ agpl3Only agpl3Plus ];
             |                              ^
            5| }
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Ensure your nixpkgs contains commit a845397040d1b85cec4ee41edb8598d8086c3d95
2. Ensure the file `~/.config/nixpkgs/config.nix` contains the contents listed above and that there is no `NIXPKGS_CONFIG` env var (or set `NIXPKGS_CONFIG` to the path of a file containing the above)
3. Run something like `nix-instantiate --eval --expr 'with import ./. {}; hello.version'` (if from a nixpkgs checkout, or import `<nixpkgs>` if appropriate).

### Expected behavior
This should run successfully (in this case, printing the version of the `hello` package).

### Additional context
Merely doing something like `blocklistedLicenses = assert builtins.isAttrs pkgs; [];` is sufficient to cause this issue. Sticking this in some of the other config values (like `allowUnfree`) doesn't cause a problem, though I didn't test all of them. Looking at the full stack trace I think it's because it's trying to test the validity of `../../build-support/cc-wrapper` during bootstrap, so it's likely just the allowlisted/blocklisted licenses that will end up evaluated here.

I really wish the config here was given `{ lib }` instead, but that's a backwards-incompatible change.

### Notify maintainers

Folks involved in the relevant PR: @reckenrode @viraptor @veprbl @emilazy @Atemu @tjni @willcohen @siraben @uri-canva

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(lily): `"darwin, home-manager"`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246676
