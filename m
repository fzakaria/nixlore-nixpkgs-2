From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Tue, 08 Nov 2022 21:57:08 +0000
Message-ID: <184833.rc1017153089@nixpkgs.nixlore.dev>
In-Reply-To: <184833.patch.d8c928b42291@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev> <184833.patch.d8c928b42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#discussion_r1017153089
X-GitHub-Login: ElvishJerricco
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

Is this correct for all video hardware? If not then that's a major showstopper.
