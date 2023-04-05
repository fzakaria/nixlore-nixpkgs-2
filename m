From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Wed, 05 Apr 2023 19:15:55 +0000
Message-ID: <224848.rc1158918511@nixpkgs.nixlore.dev>
In-Reply-To: <224848.patch.13c41f4d4e41@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev> <224848.patch.13c41f4d4e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#discussion_r1158918511
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -3,9 +3,16 @@
>  
>  let
>    cfg = config.services.xmrig;
> +  settings =
> +    if cfg.cuda.enable then {
> +      cuda.enabled = true;
> +      cuda.loader = "${pkgs.xmrig-cuda}/lib/libxmrig-cuda.so";
> +      cuda.nvml = "/run/opengl-driver/lib/libnvidia-ml.so";

`"${addOpenGLRunpath.driverLink}/lib/libnvidia-ml.so"`, but also let's see if we can simplify this later
