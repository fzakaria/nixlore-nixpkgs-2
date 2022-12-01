From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker: does not build on macOs aarch64 anymore
Date: Thu, 01 Dec 2022 17:17:26 +0000
Message-ID: <203964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203964
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The docker package cannot be built as it now requires lvm2 in buildInputs which cannot be built on macos
```
error: Package ‘lvm2-2.03.16’ in /nix/store/8c75f43ms4brvphrgdy1a8vy5dy1j0si-source/pkgs/os-specific/linux/lvm2/common.nix:167 is not supported on ‘aarch64-darwin’, refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.


       … while evaluating 'handleEvalIssue'

       at /nix/store/8c75f43ms4brvphrgdy1a8vy5dy1j0si-source/pkgs/stdenv/generic/check-meta.nix:227:38:

          226|
          227|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          228|     let

       … from call site

       at /nix/store/8c75f43ms4brvphrgdy1a8vy5dy1j0si-source/pkgs/stdenv/generic/check-meta.nix:385:16:

          384|         {
          385|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |                ^
          386|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };

       … while evaluating the attribute 'no'

       at /nix/store/8c75f43ms4brvphrgdy1a8vy5dy1j0si-source/pkgs/stdenv/generic/check-meta.nix:385:11:

          384|         {
          385|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |           ^
          386|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };

       … while evaluating the attribute 'handled'

       at /nix/store/8c75f43ms4brvphrgdy1a8vy5dy1j0si-source/pkgs/stdenv/generic/check-meta.nix:383:7:

          382|       # or, alternatively, just output a warning message.
          383|       handled =
             |       ^
          384|         {

       … while evaluating the attribute 'buildInputs' of the derivation 'docker-20.10.21'

       at /nix/store/8c75f43ms4brvphrgdy1a8vy5dy1j0si-source/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Installl docker package on macOs

### Expected behavior
lvm2 is ignored on macOs

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - channels(shyim): `"darwin, home-manager, nix-darwin-modules"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203964
