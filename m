From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pipewire: 0.3.16 -> 0.3.17
Date: Thu, 03 Dec 2020 16:11:24 +0000
Message-ID: <105362.rc535372054@nixpkgs.nixlore.dev>
In-Reply-To: <105362.rc532272934@nixpkgs.nixlore.dev>
References: <105362@nixpkgs.nixlore.dev> <105362.rc532272934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105362#discussion_r535372054
X-GitHub-Login: gebner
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

> Something like services.pipewire.sessionManager.{pipewireMediaSession, wireplumber}

I think we should wait with designing such an elaborate system until wireplumber/pipewire stabilizes a bit.  For now, the current options are enough to 1) enable optional features in pipewire-media-session, and 2) change/disable the session manager if you want to run wireplumber manually.

Anything beyond this should probably wait at least until we have a wireplumber package.

> Just want to mention that the `exec` line could be dropped and session manager launched via systemd-user instead.

That seems like a neat idea.  I'm surprised that upstream doesn't do that by default.
