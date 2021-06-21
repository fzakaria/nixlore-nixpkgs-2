From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-panel: init at 0.3.2
Date: Mon, 21 Jun 2021 03:30:03 +0000
Message-ID: <127163.rc655051451@nixpkgs.nixlore.dev>
In-Reply-To: <127163.rc654980967@nixpkgs.nixlore.dev>
References: <127163@nixpkgs.nixlore.dev> <127163.rc654980967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127163#discussion_r655051451
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-panel/default.nix b/pkgs/applications/misc/nwg-panel/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +# Extra packages called by various internal nwg-panel modules
> +, sway             # swaylock, swaymsg
> +, systemd          # systemctl
> +, wlr-randr        # wlr-randr
> +, nwg-menu
> +, withBluetoothControl ? true
> +, withBrightnessControl ? true, light
> +, withAudioControl ? true, pamixer, pulseaudio

> Do we even need those options?

No, this is mostly to reduce the closure size if needs be.

I wasn't sure whether for tools that rely on many programs we should add all the packages to the closure.
