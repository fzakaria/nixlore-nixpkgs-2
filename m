From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] singularity-tools: refactor and add definition-based image buider
Date: Thu, 06 Apr 2023 21:39:30 +0000
Message-ID: <224636.rc1160279847@nixpkgs.nixlore.dev>
In-Reply-To: <224636.patch.53a10657ff83@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev> <224636.patch.53a10657ff83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636#discussion_r1160279847
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -109,14 +81,280 @@ rec {
> [...]
> +        done
> +        mkdir -p "''${SINGULARITY_ROOTFS}/bin"
> +        "${coreutils}/bin/ln" -s "${runtimeShell}" "''${SINGULARITY_ROOTFS}/bin/sh"
> +        mkdir -p "''${SINGULARITY_ROOTFS}/usr/bin"
> +        "${coreutils}/bin/ln" -s "${coreutils}/bin/env" "''${SINGULARITY_ROOTFS}/usr/bin/env"
> +      '';
> +      environment = {
> +        PATH = "${lib.makeBinPath contents}:\${PATH:-}";

I suppose this is the alternative to the previous approach of generating a FHS-like tree (`/bin` and such). We can address this in a separate PR, but I wanted to explore (ab)using ext3 and populate both `/nix/store` and `/bin` using hardlinks. This way I could hide the container's `/nix` with `--bind /tmp:/nix` and still having working `sh` and `nix` (assuming I've built them statically linked)
