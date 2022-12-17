From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release: build iso_minimal_new_kernel for stable
Date: Sat, 17 Dec 2022 02:48:07 +0000
Message-ID: <204773.c1355977237@nixpkgs.nixlore.dev>
In-Reply-To: <204773@nixpkgs.nixlore.dev>
References: <204773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204773#issuecomment-1355977237
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we merge this, the `tested` jobset will fail every kernel upgrade.

The reason this is missing is because it fails evaluation. **Not** because it is missing from the `tested` jobset.

From the evaluation errors tab:

```
in job ‘nixos.iso_minimal_new_kernel.x86_64-linux’:
error: Package ‘zfs-kernel-2.1.6-6.0.11’ in /nix/store/j5a7i3dvxslg2ychfy53wdhg1m3xfrwm-source/pkgs/os-specific/linux/zfs/default.nix:197 is marked as broken, refusing to evaluate.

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
```

Whenever `new_kernel` starts evaluating successfully again, it will be present in that list again.

So no, we cannot merge this one. Unless you want to break the channels every few months for a few weeks/months.
