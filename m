From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvidia-container: 1.5.0 -> 1.9.0
Date: Wed, 11 May 2022 16:58:33 +0000
Message-ID: <172336.rc870549558@nixpkgs.nixlore.dev>
In-Reply-To: <172336.patch.d86c60502691@nixpkgs.nixlore.dev>
References: <172336@nixpkgs.nixlore.dev> <172336.patch.d86c60502691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172336#discussion_r870549558
X-GitHub-Login: lovesegfault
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

You don't need to do it like this, you can put your call to `substituteAll` inside the `patches = []` and it just works

`patches = [(substituteAll ...)]`
