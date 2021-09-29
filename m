From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Wed, 29 Sep 2021 18:44:20 +0000
Message-ID: <139354.rc718791437@nixpkgs.nixlore.dev>
In-Reply-To: <139354.rc718305450@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev> <139354.rc718305450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#discussion_r718791437
X-GitHub-Login: colemickens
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

The only alternative that I've identified, as mentioned, is https://github.com/NVIDIA/egl-wayland/issues/39#issuecomment-927288015 which feels like an inferior option for multiple reasons.
