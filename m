From: "cid-chan" <cid-chan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mysql80
Date: Thu, 01 Jun 2023 09:27:31 +0000
Message-ID: <235357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235357
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. run `nix build github:nixos/nixpkgs?rev=3a70dd92993182f8e514700ccf5b1ae9fc8a3b8d#mysql80`  (head of branch `nixos-23.05` at the time.)

### Build log

```
       error: Package ‘openssl-1.1.1u’ in /nix/store/9c6ikvw6cmd24gw39l881sjvaq09yrkp-source/pkgs/development/libraries/openssl/default.nix:210 is marked as insecure, refusing to evaluate.


       Known issues:
        - OpenSSL 1.1 is reaching its end of life on 2023/09/11 and cannot be supported through the NixOS 23.05 release cycle. https://www.openssl.org/blog/blog/2023/03/28/1.1.1-EOL/

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) for `nixos-rebuild` you can add ‘openssl-1.1.1u’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "openssl-1.1.1u"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘openssl-1.1.1u’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "openssl-1.1.1u"
              ];
            }
```

### Additional context

The following expression builds:

```nix
let
  nixpkgs = builtins.getFlake ("github:nixos/nixpkgs?rev=3a70dd92993182f8e514700ccf5b1ae9fc8a3b8d");
  pkgs = import nixpkgs.outPath { system = "x86_64-linux"; };
  mysql80 = pkgs.mysql80.override { inherit (pkgs) openssl; };
in
  mysql80
```

### Notify maintainers

@orivej 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.11, NixOS, 23.05 (Stoat), 23.05.20230417.f00994e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/run/current-system/sw/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235357
