From: "jankrejci" <jankrejci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidia_x11: 525.89.02 -> 530.41.03
Date: Wed, 27 Mar 2024 19:48:33 +0000
Message-ID: <222762.rc1541936300@nixpkgs.nixlore.dev>
In-Reply-To: <222762.patch.91f99f14ff83@nixpkgs.nixlore.dev>
References: <222762@nixpkgs.nixlore.dev> <222762.patch.91f99f14ff83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222762#discussion_r1541936300
X-GitHub-Login: jankrejci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -3,7 +3,7 @@ source $stdenv/setup
>  
>  unpackManually() {
>      skip=$(sed 's/^skip=//; t; d' $src)
> -    tail -n +$skip $src | xz -d | tar xvf -
> +    tail -n +$skip $src | bsdtar xvf -

This one unfortunatelly broke my installation of nixGL with NVIDIA-Linux-x86_64-470.239.06 driver
trying to install `nixgl.auto.nixGLNvidia`
command `nix-env -iA nixgl.auto.nixGLNvidia` generates the same error
```
Terminated
/nix/store/pxvl01q3az1543jx1vzzj3ap2jkpkhx5-builder.sh: line 6: bsdtar: command not found
tail: error writing 'standard output': Broken pipe
```
