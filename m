From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/evdevremapkeys: init
Date: Wed, 29 Jul 2020 07:37:31 +0000
Message-ID: <94100.rc462099390@nixpkgs.nixlore.dev>
In-Reply-To: <94100.rc462098020@nixpkgs.nixlore.dev>
References: <94100@nixpkgs.nixlore.dev> <94100.rc462098020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94100#discussion_r462099390
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/evdevremapkeys.nix b/nixos/modules/services/hardware/evdevremapkeys.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  };
> +
> +  config = mkIf (cfg.devices != []) {
> +
> +    systemd.services.evdevremapkeys = {
> +      description = "Remap Evdev Input";
> +      after = [ "systemd-udev-settle.service" ];

From the source code of `evdevremapkeys` it seems they subscribe to `udev` events properly; so I don't think there is any need to wait for `systemd-udev-settle`

https://github.com/philipl/evdevremapkeys/blob/6626275333818fbdedc9b6ab20dc12531e29b399/evdevremapkeys/evdevremapkeys.py#L344-L345
