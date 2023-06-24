From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sublime4 failed to build , caused by openssl_1_1 being marked insecure
Date: Sat, 24 Jun 2023 17:00:40 +0000
Message-ID: <239615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239615
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build sublime4 (against nixos-23.05 or nixos-unstable)

### Build log
```
error:
       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'sublimetext4-4143'
         whose name attribute is located at /nix/store/yd0l7092ykql0k60fn1jxlqxl16wp4vn-source/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'sublime_text' of derivation 'sublimetext4-4143'

         at /nix/store/yd0l7092ykql0k60fn1jxlqxl16wp4vn-source/pkgs/applications/editors/sublime/4/common.nix:124:3:

          123|
          124|   ${primaryBinary} = binaryPackage;
             |   ^
          125|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘openssl-1.1.1u’ in /nix/store/yd0l7092ykql0k60fn1jxlqxl16wp4vn-source/pkgs/development/libraries/openssl/default.nix:210 is marked as insecure, refusing to evaluate.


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

Add any other context about the problem here.

### Notify maintainers

@jtojnar @wmertens @demin-dmitriy @zimbatm

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230604.e7603eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/nix/store/q6p550fq8sx3xxhb256x3pdbxj1r88wm-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239615
