From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Tue, 08 Nov 2022 20:57:23 +0000
Message-ID: <184833.rc1017105603@nixpkgs.nixlore.dev>
In-Reply-To: <184833.rc1014768352@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev> <184833.rc1014768352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#discussion_r1017105603
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/osk-sdl.nix b/nixos/modules/system/boot/osk-sdl.nix
> @@ -0,0 +1,92 @@
> [...]
> +            "systemd-vconsole-setup.service"
> +          ];
> +          before = [
> +            "shutdown.target"
> +          ];
> +          script = ''
> +            mkdir -p /run/opengl-driver/
> +            cp -r ${pkgs.mesa.drivers}/* /run/opengl-driver/

Maybe we should use `config.hardware.opengl.package` or [the `buildEnv` results](https://github.com/NixOS/nixpkgs/blob/9f1f990aee8ca8bc847bf41feabe0d91d8a59dc4/nixos/modules/hardware/opengl.nix#L13-L21) that combine both `package` and `extraPackages` but that would need to be exposed first.
