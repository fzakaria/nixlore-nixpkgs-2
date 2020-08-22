From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sommelier: init at 2020-08-10-be4e16f
Date: Sat, 22 Aug 2020 14:03:09 +0000
Message-ID: <95874.rc475094223@nixpkgs.nixlore.dev>
In-Reply-To: <95874.patch.f08e7f3a9585@nixpkgs.nixlore.dev>
References: <95874@nixpkgs.nixlore.dev> <95874.patch.f08e7f3a9585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95874#discussion_r475094223
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sommelier/default.nix b/pkgs/tools/wayland/sommelier/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "-Dxwayland_path=${xwayland}/bin/Xwayland"
> +    "-Dpeer_cmd_prefix=${placeholder "out"}/bin/sommelier"
> +    "-Dxwayland_gl_driver_path=/run/opengl-driver/lib/dri"
> +    "-Dxwayland_shm_driver=noop"
> +    "-Dshm_driver=noop"
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = ["-DVIRTWL_DEVICE=NULL"];

What’s your use case for Sommelier if you’re not using it with virtio wayland? it would feel very weird to be to package Sommelier without virtio wayland Support since that’s (to me at least) its most compelling feature.
