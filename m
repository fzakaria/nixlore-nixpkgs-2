From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Mon, 18 Sep 2023 14:05:08 +0000
Message-ID: <249259.c1723496879@nixpkgs.nixlore.dev>
In-Reply-To: <249259@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#issuecomment-1723496879
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd, I'm not seeing it in my output:
```console
[connorbaker@nixos-desktop:~/nixpkgs]$ nom build --impure .#python3Packages.torch
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/mynv1irinq3kimslb75sm4kl88q5jah7-source/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'

         at /nix/store/mynv1irinq3kimslb75sm4kl88q5jah7-source/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘python3.10-torch-2.0.1’ in /nix/store/mynv1irinq3kimslb75sm4kl88q5jah7-source/pkgs/development/python-modules/torch/default.nix:439 is marked as broken, refusing to evaluate.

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
┏━ 1 Errors: 
┃ error:
┃        … while evaluating the attribute 'drvPath'
┃ 
┃          at /nix/store/mynv1irinq3kimslb75sm4kl88q5jah7-source/lib/customisation.nix:222:7:
┃ 
┃           221|     in commonAttrs // {
┃           222|       drvPath = assert condition; drv.drvPath;
┃              |       ^
┃           223|       outPath = assert condition; drv.outPath;
┃ 
┃        … while evaluating the attribute 'drvPath'
┃ 
┃          at /nix/store/mynv1irinq3kimslb75sm4kl88q5jah7-source/lib/customisation.nix:222:7:
┃ 
┃           221|     in commonAttrs // {
┃           222|       drvPath = assert condition; drv.drvPath;
┃              |       ^
┃           223|       outPath = assert condition; drv.outPath;
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full trace)
┃ 
┃        error: Package ‘python3.10-torch-2.0.1’ in /nix/store/mynv1irinq3kimslb75sm4kl88q5jah7-source/pkgs/development/python-modules/torch/default.nix:439 is marke…
┃ 
┃        a) To temporarily allow broken packages, you can use an environment variable
┃           for a single invocation of the nix tools.
┃ 
┃             $ export NIXPKGS_ALLOW_BROKEN=1
┃ 
┃         Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
┃         (Flake) command, `--impure` must be passed in order to read this
┃         environment variable.
┃ 
┃        b) For `nixos-rebuild` you can set
┃          { nixpkgs.config.allowBroken = true; }
┃        in configuration.nix to override this.
┃ 
┃        c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
┃          { allowBroken = true; }
┃        to ~/.config/nixpkgs/config.nix.
┣━━━                                                            
┗━ ∑︎ ⚠︎ Exited with 1 errors reported by nix at 14:02:48 after 3s
```
EDIT: 🤦‍♂️

It was `nom`. It appears when using just `nix`:
```console
[connorbaker@nixos-desktop:~/nixpkgs]$ nix build --impure .#python3Packages.torch
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
trace: warning: Magma cudaPackages does not match cudaPackages
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/mynv1irinq3kimslb75sm4kl88q5jah7-source/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'

         at /nix/store/mynv1irinq3kimslb75sm4kl88q5jah7-source/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘python3.10-torch-2.0.1’ in /nix/store/mynv1irinq3kimslb75sm4kl88q5jah7-source/pkgs/development/python-modules/torch/default.nix:439 is marked as broken, refusing to evaluate.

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
