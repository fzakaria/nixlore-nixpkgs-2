From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offlineimap: remove optional insecure kerberos dependency
Date: Thu, 23 Jun 2022 18:37:54 +0000
Message-ID: <178728.c1164744323@nixpkgs.nixlore.dev>
In-Reply-To: <178728@nixpkgs.nixlore.dev>
References: <178728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178728#issuecomment-1164744323
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~/nixpkgs - (master) $ nix-instantiate -A offlineimap
error: Package ‘python3.10-kerberos-1.3.1’ in /home/andy/nixpkgs/pkgs/development/python-modules/kerberos/default.nix:22 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2015-3206

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) for `nixos-rebuild` you can add ‘python3.10-kerberos-1.3.1’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "python3.10-kerberos-1.3.1"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘python3.10-kerberos-1.3.1’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "python3.10-kerberos-1.3.1"
              ];
            }
(use '--show-trace' to show detailed location information)
```
