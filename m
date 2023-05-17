From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops_unstable has insecure dependency
Date: Wed, 17 May 2023 16:49:08 +0000
Message-ID: <214229.c1551745861@nixpkgs.nixlore.dev>
In-Reply-To: <214229@nixpkgs.nixlore.dev>
References: <214229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214229#issuecomment-1551745861
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has regressed.

Looks like I missed the ping in #224434

```
error: Package ‘python3.10-cryptography-3.4.8’ in /home/user/h/nixpkgs/pkgs/applications/networking/cluster/nixops/poetry.lock:0 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2022-4304
        - CVE-2023-0215
        - CVE-2023-0216
        - CVE-2023-0217
        - CVE-2023-0401
        - CVE-2022-4203
        - CVE-2022-4450
        - CVE-2023-23931

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) for `nixos-rebuild` you can add ‘python3.10-cryptography-3.4.8’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "python3.10-cryptography-3.4.8"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘python3.10-cryptography-3.4.8’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "python3.10-cryptography-3.4.8"
              ];
            }
```
