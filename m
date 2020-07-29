From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/evdevremapkeys: init
Date: Wed, 29 Jul 2020 07:34:50 +0000
Message-ID: <94100.rc462098020@nixpkgs.nixlore.dev>
In-Reply-To: <94100.patch.ccbe0a5ad6c7@nixpkgs.nixlore.dev>
References: <94100@nixpkgs.nixlore.dev> <94100.patch.ccbe0a5ad6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94100#discussion_r462098020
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

I was reading the manpage of `systemd-udev-settle` and it said:

        Using this service is not recommended.  There can be no guarantee that hardware is fully discovered at any specific
       time, because the kernel does hardware detection asynchronously, and certain buses and devices take a very long
       time to become ready, and also additional hardware may be plugged in at any time. Instead, services should
       subscribe to udev events and react to any new hardware as it is discovered. Services that, based on configuration,
       expect certain devices to appear, may warn or report failure after a timeout. This timeout should be tailored to
       the hardware type. Waiting for systemd-udev-settle.service usually slows boot significantly, because it means
       waiting for all unrelated events too.


I also saw that the example upstream provides doesn't depend on it https://github.com/philipl/evdevremapkeys/blob/master/examples/evdevremapkeys.service

Why do we need it?
