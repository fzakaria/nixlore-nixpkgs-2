From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Tue, 08 Nov 2022 22:04:34 +0000
Message-ID: <184833.rc1017158552@nixpkgs.nixlore.dev>
In-Reply-To: <184833.patch.d8c928b42291@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev> <184833.patch.d8c928b42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#discussion_r1017158552
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/osk-sdl.nix b/nixos/modules/system/boot/osk-sdl.nix
> @@ -0,0 +1,92 @@
> [...]
> +            mkdir -p /run/opengl-driver/
> +            cp -r ${pkgs.mesa.drivers}/* /run/opengl-driver/
> +
> +            export SDL_VIDEODRIVER=kmsdrm
> +            for file in `ls /run/systemd/ask-password/*`; do
> +              socket="$(cat "$file" | ${pkgs.gnugrep}/bin/grep "Socket=" | cut -d= -f2)"
> +              ${pkgs.osk-sdl}/bin/osk-sdl -c ${pkgs.osk-sdl}/etc/osk.conf -d x -n x -k -s | ${pkgs.systemd}/lib/systemd/systemd-reply-password 1 "$socket"
> +            done

Looking at https://github.com/systemd/systemd/blob/main/src/tty-ask-password-agent/tty-ask-password-agent.c, this appears to be a very incomplete way to respond to password requests.
