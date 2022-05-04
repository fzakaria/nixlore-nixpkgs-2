From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 04 May 2022 15:56:59 +0000
Message-ID: <158486.rc865007238@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc859977425@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc859977425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r865007238
X-GitHub-Login: SomeoneSerge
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

I meant that the machine where we build the package and the machine where we use it probably (I'm really not familiar with the subject) should have the same platform because of how we use derivations (e.g. `nvidia-docker`) in string interpolation (e.g. `" ... ${... nvidia-docker ...} ..."`). If we just put these in `nativeBuildInputs`, we'd have the same limitation. Doesn't matter I guess
