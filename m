From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Wed, 29 Sep 2021 19:43:58 +0000
Message-ID: <139354.rc718831057@nixpkgs.nixlore.dev>
In-Reply-To: <139354.rc718305450@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev> <139354.rc718305450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#discussion_r718831057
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

We're way, way, way beyond any GL stuff working right in not-NixOS. I'm not interested in that even remotely being a goal of this PR. Using an env var over a path carries its own problems, including things like environment propagating differently, rather than symlinks updating instantly, etc.
