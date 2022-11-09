From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Wed, 09 Nov 2022 12:29:34 +0000
Message-ID: <184833.rc1017874325@nixpkgs.nixlore.dev>
In-Reply-To: <184833.rc1014768352@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev> <184833.rc1014768352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#discussion_r1017874325
X-GitHub-Login: tomfitzhenry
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

> You can use `boot.initrd.systemd.contents."/run/opengl-driver".source = pkgs.mesa.drivers.outPath;`

I tried this, but the test failed (SDL window did not raise). I've not yet diagnosed the issue.
