From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: Bad configuration option: gssapikexalgorithms (on Fedora)
Date: Thu, 03 Mar 2022 12:07:42 +0000
Message-ID: <160527.c1057978234@nixpkgs.nixlore.dev>
In-Reply-To: <160527@nixpkgs.nixlore.dev>
References: <160527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160527#issuecomment-1057978234
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using overlays or something like `(git.override { openssh = openssh_gssapi; })` (not tested, likely contains some typos, etc.).

I tried this and it fails because the package is insecure. Any clues on how to fix that (I'm on a nix flake, so exported variables don't work):

```
> nix develop
error: Package ‘openssh-with-gssapi-8.4p1’ in /nix/store/n405zwzcpb3mjxb2ml484nq8vwrn2aph-source/pkgs/tools/networking/openssh/common.nix:164 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2021-28041
        - CVE-2021-41617

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) for `nixos-rebuild` you can add ‘openssh-with-gssapi-8.4p1’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "openssh-with-gssapi-8.4p1"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘openssh-with-gssapi-8.4p1’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "openssh-with-gssapi-8.4p1"
              ];
            }
(use '--show-trace' to show detailed location information)
```
