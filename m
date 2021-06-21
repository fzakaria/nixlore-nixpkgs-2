From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-panel: init at 0.3.2
Date: Mon, 21 Jun 2021 10:38:18 +0000
Message-ID: <127163.rc655266008@nixpkgs.nixlore.dev>
In-Reply-To: <127163.rc654980967@nixpkgs.nixlore.dev>
References: <127163@nixpkgs.nixlore.dev> <127163.rc654980967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127163#discussion_r655266008
X-GitHub-Login: SuperSandro2000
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

> Options for a smaller closure size is always good in my book.

Depends. For packages like diffoscope with lots of very big dependencies this makes sense but that does not really apply here. Who will be using this package without the tiny light package? The difference in closure size is negligible and having those options just makes the package unnecessary complex. Having less obscure options no one is really using makes nixpkgs easier to maintain.
