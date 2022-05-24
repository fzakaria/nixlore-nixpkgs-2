From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 24 May 2022 04:42:26 +0000
Message-ID: <158486.rc880051715@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc859977425@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc859977425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r880051715
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/template.nix b/pkgs/applications/virtualization/singularity/template.nix
> @@ -0,0 +1,187 @@
> [...]
> +    # Explicitly configure paths in the config file
> +    sed -i 's|^# mksquashfs path =.*$|mksquashfs path = ${lib.makeBinPath [squashfsTools]}/mksquashfs|' $out/etc/${projectName}/${projectName}.conf
> +    sed -i 's|^# unsquashfs path =.*$|unsquashfs path = ${lib.makeBinPath [squashfsTools]}/unsquashfs|' $out/etc/${projectName}/${projectName}.conf
> +    sed -i 's|^# cryptsetup path =.*$|cryptsetup path = ${lib.makeBinPath [cryptsetup]}/cryptsetup|' $out/etc/${projectName}/${projectName}.conf
> +    sed -i 's|^# go path =.*$|go path = ${lib.makeBinPath [go]}/go|' $out/etc/${projectName}/${projectName}.conf
> +    ${lib.optionalString enableNvidiaContainerCli ''
> +      sed -i 's|^# nvidia-container-cli path =.*$|nvidia-container-cli path = ${lib.makeBinPath [nvidia-docker]}/nvidia-container-cli|' $out/etc/${projectName}/${projectName}.conf
> +      sed -i 's|^# ldconfig path =.*$|ldconfig path = ${lib.makeBinPath [glibc.bin]}/ldconfig|' $out/etc/${projectName}/${projectName}.conf

> We should drop this (and the `glibc` argument): when Nix is used on top of a FHS distribution, it is explicitly expected that the underlying system's `ldconfig` would be used, cf. [apptainer/singularity#5671](https://github.com/apptainer/singularity/pull/5671)

Done.
