From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: allow disabling web support; disable on aarch64-darwin due to #172397
Date: Mon, 04 Jul 2022 17:47:35 +0000
Message-ID: <179924.c1174034765@nixpkgs.nixlore.dev>
In-Reply-To: <179924@nixpkgs.nixlore.dev>
References: <179924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179924#issuecomment-1174034765
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 - It's possible that I'm doing this wrong, but... I'm still seeing the evaluation error on `staging-next`, commit 33b3f971a7f6c774fb69a4c9a37eb11e3129e465

```
$ nix build './#legacyPackages.aarch64-darwin.python3Packages.twisted'
error: Package ‘python3.10-pyopenssl-22.0.0’ in /nix/store/168rj5f62ajfsk1p75yjw8sxvxsqkgvs-source/pkgs/development/python-modules/pyopenssl/default.nix:73 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```
