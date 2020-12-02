From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pipewire: 0.3.16 -> 0.3.17
Date: Wed, 02 Dec 2020 23:06:33 +0000
Message-ID: <105362.rc534542646@nixpkgs.nixlore.dev>
In-Reply-To: <105362.rc532272934@nixpkgs.nixlore.dev>
References: <105362@nixpkgs.nixlore.dev> <105362.rc532272934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105362#discussion_r534542646
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -65,38 +92,81 @@ in {
> [...]
> +        load-module libpipewire-module-access
> +        load-module libpipewire-module-adapter
> +        load-module libpipewire-module-link-factory
> +        load-module libpipewire-module-session-manager
> +
> +        create-object spa-node-factory factory.name=support.node.driver node.name=Dummy priority.driver=8000
> +
> +        exec ${cfg.package}/bin/pipewire-media-session ${lib.concatStringsSep " " cfg.mediaSessionExtraArguments}

~~Hmm should this be handled by something like `extraEtcFiles`?~~ Or, on second thought, maybe this should be handled entirely on the module level, like `services.xserver.displayManager.*`? Something like `services.pipewire.sessionManager.{pipewireMediaSession, wireplumber}`. Considering that displayManager is a pretty visible precedent maybe that's the best solution already for consistency reasons.
