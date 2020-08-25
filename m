From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sommelier: init at 2020-08-10-be4e16f
Date: Tue, 25 Aug 2020 19:24:10 +0000
Message-ID: <95874.rc476684308@nixpkgs.nixlore.dev>
In-Reply-To: <95874.rc475094223@nixpkgs.nixlore.dev>
References: <95874@nixpkgs.nixlore.dev> <95874.rc475094223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95874#discussion_r476684308
X-GitHub-Login: offlinehacker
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

One example would be running sommelier in linux container and let it use your system wayland compositor. This way processes in container can use sommelier for wayland compositon, instead of directly connecting to system wayland, thus providing extra layer of security.
