From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: init module
Date: Mon, 07 Feb 2022 02:40:21 +0000
Message-ID: <158321.rc800282274@nixpkgs.nixlore.dev>
In-Reply-To: <158321.rc800223429@nixpkgs.nixlore.dev>
References: <158321@nixpkgs.nixlore.dev> <158321.rc800223429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158321#discussion_r800282274
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/easyeffects.nix b/nixos/modules/services/desktops/pipewire/easyeffects.nix
> @@ -0,0 +1,45 @@
> [...]
> +        message = "Easyeffects requires Pipewire to be enabled and is not compatible with PulseAudio.";
> +      }
> +    ];
> +
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ];
> +
> +    systemd.user.services.easyeffects = {

I'm not aware of a better way to install easyeffects on NixOS and have it run in the background by default.

> this service has nothing to do with upstream Pipewire

Are you suggesting that this module should instead reside somewhere else in nixpkgs than `services/desktops/pipewire`? I'd be happy to work with easyeffects developers to find out which way they prefer to have the software installed on NixOS but they have no official NixOS-related documentation so I'm just trying to integrate something clean there. I'd be happy to change it if they aren't happy but there is no word from them.
