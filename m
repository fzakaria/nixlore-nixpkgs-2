From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvidia-container: 1.5.0 -> 1.9.0
Date: Wed, 11 May 2022 17:25:12 +0000
Message-ID: <172336.rc870571757@nixpkgs.nixlore.dev>
In-Reply-To: <172336.rc870549558@nixpkgs.nixlore.dev>
References: <172336@nixpkgs.nixlore.dev> <172336.rc870549558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172336#discussion_r870571757
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
> @@ -56,27 +53,54 @@ stdenv.mkDerivation rec {
> [...]
> +    cp -r ${nvidia-modprobe}/* deps/src/nvidia-modprobe-${modprobeVersion}
>      chmod -R u+w deps/src
>      pushd deps/src
> -    patch -p0 < ${./modprobe.patch}
> -    touch nvidia-modprobe-${modp-ver}/.download_stamp
> +
> +    patch -p0 < ${modprobePatch}
> +    touch nvidia-modprobe-${modprobeVersion}/.download_stamp

I can't get this to work. The patch seems to require `-p0`. Can we leave this bit as is? It's preexisting.
