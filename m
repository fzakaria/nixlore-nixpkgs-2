From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.sd_image_new_kernel.aarch64-linux is not building on Hydra
Date: Tue, 22 Feb 2022 03:41:53 +0000
Message-ID: <161296.c1047396159@nixpkgs.nixlore.dev>
In-Reply-To: <161296@nixpkgs.nixlore.dev>
References: <161296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161296#issuecomment-1047396159
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it happens every release of Linux because of the hard dependency on ZFS.

The job page has this banner:

![image](https://user-images.githubusercontent.com/132835/155058931-608af662-5b82-467f-8862-ce5f28ce5bd2.png)

When this happens, for any build, copy the job name part after the colon (`nixos.sd_image_new_kernel.aarch64-linux`). Go to the [jobset page](https://hydra.nixos.org/jobset/nixos/trunk-combined) (tip: it's linked directly left of the job name you copied), then to the [Evaluation Errors tab](https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors), and search for the job name.

Current issue is, as expected:

```
in job ‘nixos.sd_image_new_kernel.aarch64-linux’:
error: Package ‘zfs-kernel-2.1.2-5.16.10’ in /nix/store/d9wpzgyjlpw1424kw2lyilah6690fnk3-source/pkgs/os-specific/linux/zfs/default.nix:195 is marked as broken, refusing to evaluate.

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

See also: #59863.
