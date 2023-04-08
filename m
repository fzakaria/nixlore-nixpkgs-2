From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] singularity-tools: refactor and add definition-based image buider
Date: Sat, 08 Apr 2023 09:39:42 +0000
Message-ID: <224636.rc1161090120@nixpkgs.nixlore.dev>
In-Reply-To: <224636.rc1160279847@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev> <224636.rc1160279847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636#discussion_r1161090120
X-GitHub-Login: ShamrockLee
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

> I suppose this is the alternative to the previous approach of generating a FHS-like tree (`/bin` and such).

Yes. The `PATH`-based approach seems cleaner for me, which is also how `nix shell` works. As both of them has its use cases (Nixy idiom vs. FHS PATH compatibility), we could allow users to decide which to use.



> We can address this in a separate PR, but I wanted to explore (ab)using ext3 and populate both `/nix/store` and `/bin` using hardlinks. This way I could hide the container's `/nix` with `--bind /tmp:/nix` and still having working `sh` and `nix` (assuming I've built them statically linked)

HPC might be based upon a distributed filesystems; great chance that they don't support hard links. Former versions of Singularity simply extracts the SquashFS image on the host. If the machine have some sort of TMPDIR where local filesystems like ext4 or tmpfs are mounted, you could have it extract there and (hopefully) enjoy the hard links. If you don't have access hard-link supported spaces, there might be problems extracting an image like that.

A good news is that both Apptainer and SingularityCE now tries to mount the image with the `squashfuse` command from the environment before falling back to extracting, and that SquashFS does support hard links on its own. I added `squashfuse`  to the defaultPath and wrapper PATH of both `apptainer` and `singularity` along with the version bump #224683. Let's make it land on the stable release of Nixpkgs.
