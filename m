From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: init module
Date: Mon, 07 Feb 2022 02:35:49 +0000
Message-ID: <158321.rc800281151@nixpkgs.nixlore.dev>
In-Reply-To: <158321.rc800223019@nixpkgs.nixlore.dev>
References: <158321@nixpkgs.nixlore.dev> <158321.rc800223019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158321#discussion_r800281151
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/easyeffects.nix b/nixos/modules/services/desktops/pipewire/easyeffects.nix
> @@ -0,0 +1,45 @@
> [...]
> +      {
> +        assertion = config.services.pipewire.enable && !config.hardware.pulseaudio.enable;
> +        message = "Easyeffects requires Pipewire to be enabled and is not compatible with PulseAudio.";
> +      }
> +    ];
> +
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ];

> As I understand it, the point of this module is to have EasyEffects autostart

That is precisely why I decided to create this module. I think it is a much more elegant solution rather than relying on the kind of stateful workaround you are suggesting to start the "service". Additionally, just launching a one-off process like that makes it more annoying to restart the service etc.
