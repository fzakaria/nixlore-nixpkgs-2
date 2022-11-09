From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Wed, 09 Nov 2022 08:37:04 +0000
Message-ID: <184833.rc1017617893@nixpkgs.nixlore.dev>
In-Reply-To: <184833.rc1017153089@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev> <184833.rc1017153089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#discussion_r1017617893
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/osk-sdl.nix b/nixos/modules/system/boot/osk-sdl.nix
> @@ -0,0 +1,92 @@
> [...]
> +          before = [
> +            "shutdown.target"
> +          ];
> +          script = ''
> +            mkdir -p /run/opengl-driver/
> +            cp -r ${pkgs.mesa.drivers}/* /run/opengl-driver/
> +
> +            export SDL_VIDEODRIVER=kmsdrm

I think this should be correct for all video hardware, although it appears that SDL also supports directfb ([source](https://wiki.libsdl.org/FAQUsingSDL#linux)).
