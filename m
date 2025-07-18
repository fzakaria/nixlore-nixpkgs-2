From: "okeeffed" <okeeffed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consistently seeing SSL errors across nix commands for multi-user install on MacOS
Date: Fri, 18 Jul 2025 07:03:55 +0000
Message-ID: <200450.c3087490434@nixpkgs.nixlore.dev>
In-Reply-To: <200450@nixpkgs.nixlore.dev>
References: <200450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200450#issuecomment-3087490434
X-GitHub-Login: okeeffed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like it might be stale. Single user mode looks to no longer be supported on macOS after 2023 sometime.

In case it's worth it for a more recent update, I did the following to get Netskope and Nix playing nice for me on macOS:

1. Uninstall the existing Nix. Did this to go from scratch.
2. Run the installer with some preconfigured arguments passed:

```sh
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix \
   | sh -s -- install \
    --extra-conf "trusted-users = root $(whoami)" \
    --ssl-cert-file "$NIX_SSL_CERT_FILE"
```

My `NIX_SSL_CERT_FILE` variable was set to `/Library/Application Support/Netskope/STAgent/data/nscacert_combined.pem`.

The extra conf looked to have ended up in `/etc/nix/nix.custom.conf`. No idea where `--ssl-cert-file` ended up so maybe it's not necessary.

```txt
# /etc/nix/nix.custom.conf
# Written by https://github.com/DeterminateSystems/nix-installer.
# The contents below are based on options specified at installation time.

trusted-users = root dennis.okeeffe
```

I was organising home manager myself, so I ran the following after:

```s
nix-channel --add https://nixos.org/channels/nixpkgs-unstable
nix-channel --add https://github.com/nix-community/home-manager/archive/master.tar.gz home-manager
nix-channel --update
```

This looked to work **without** running into the original SSL error.

> Since I installed the deterministic version of Nix and it deprecates `nix-channel` for Nix flakes, I was coping a warning.

Hopefully this helps someone and isn't too much of a misdirection if things go wrong. 

Shout out as always to Netskope for wasting our time.
