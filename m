From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64-support for NVIDIA closed and open source drivers
Date: Thu, 13 Apr 2023 11:29:18 +0000
Message-ID: <225741.rc1165390553@nixpkgs.nixlore.dev>
In-Reply-To: <225741.patch.2a6b15d371f3@nixpkgs.nixlore.dev>
References: <225741@nixpkgs.nixlore.dev> <225741.patch.2a6b15d371f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225741#discussion_r1165390553
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/open.nix b/pkgs/os-specific/linux/nvidia-x11/open.nix
> @@ -33,8 +37,10 @@ stdenv.mkDerivation {
> [...]
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];
>      maintainers = with maintainers; [ nickcao ];
>      inherit broken;
>    };
> -}
> +} // lib.optionalAttrs stdenv.hostPlatform.isAarch64 {
> +  NIX_CFLAGS_COMPILE = "-fno-stack-protector";
> +})

Please use `env.NIX_CFLAGS_COMPILE` as we are now migrating to structured attrs.
