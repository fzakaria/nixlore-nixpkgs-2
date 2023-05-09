From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity cannot use nvidia gpu.
Date: Tue, 09 May 2023 14:53:41 +0000
Message-ID: <230851.c1540293165@nixpkgs.nixlore.dev>
In-Reply-To: <230851@nixpkgs.nixlore.dev>
References: <230851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230851#issuecomment-1540293165
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply.
I followed your advice and tried the override and was able to use the GPU.
Here is the code
This is simply adding a process to append the nvidia-docker path to the singularity.conf
```nix
  nixpkgs.overlays = [
    (final: prev: {
      _singularity = prev.singularity.overrideAttrs (old: rec {
        postFixup =
          old.postFixup
          + ''
            ${prev.lib.optionalString true ''
              substituteInPlace "$out/etc/singularity/singularity.conf" \
                --replace "# nvidia-container-cli path =" "nvidia-container-cli path = ${prev.nvidia-docker}/bin/nvidia-container-cli"
            ''}
          '';
      });
      singularity = config.programs.singularity.packageOverriden;
    })
  ];
  programs.singularity.enable = true;
  programs.singularity.package = pkgs._singularity;
```

I mentioned earlier that when conf was entered in `/usr/local/etc/singularity`, it was not reflected, and the same is true for '/etc/singularity'.
I referred to [this docs](https://docs.sylabs.io/guides/latest/admin-guide/configfiles.html).
