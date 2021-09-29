From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Wed, 29 Sep 2021 19:37:58 +0000
Message-ID: <139354.rc718827103@nixpkgs.nixlore.dev>
In-Reply-To: <139354.rc718305450@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev> <139354.rc718305450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#discussion_r718827103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -284,6 +284,10 @@ in
>        source = "${nvidia_x11.bin}/share/nvidia/nvidia-application-profiles-rc";
>      };
>  
> +    # 'nvidia_x11' installs it's files to /run/opengl-driver/...
> +    environment.etc."egl/egl_external_platform.d".source =
> +      "/run/opengl-driver/share/egl/egl_external_platform.d/";

Settings an ENV to the right path in the nix store sounds like a perfect solution to me which also works without nixos.
