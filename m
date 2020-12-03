From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pipewire: 0.3.16 -> 0.3.17
Date: Thu, 03 Dec 2020 01:44:58 +0000
Message-ID: <105362.rc534604115@nixpkgs.nixlore.dev>
In-Reply-To: <105362.rc532272934@nixpkgs.nixlore.dev>
References: <105362@nixpkgs.nixlore.dev> <105362.rc532272934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105362#discussion_r534604115
X-GitHub-Login: ilya-fedin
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

Just want to mention that the `exec` line could be dropped and session manager launched via systemd-user instead.
