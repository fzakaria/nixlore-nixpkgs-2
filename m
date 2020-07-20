From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 20 Jul 2020 11:16:55 +0000
Message-ID: <92106.rc457290497@nixpkgs.nixlore.dev>
In-Reply-To: <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r457290497
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -100,56 +115,180 @@ in
> [...]
> +          optional (cfg.home != stateDir) "${cfg.home}/${settingsDir}:${stateDir}/${settingsDir}"
> +          ++ [ "${cfg.settings.download-dir}:${stateDir}/Downloads" ]
> +          ++ optional cfg.settings.incomplete-dir-enabled "${cfg.settings.incomplete-dir}:${stateDir}/.incomplete";
> +        # The following options give:
> +        # systemd-analyze security transmission
> +        # → Overall exposure level for transmission.service: 1.5 OK
> +        AmbientCapabilities = "";
> +        CapabilityBoundingSet = "";

Tiny nitpick, but I **believe** `[]` is preferred here... (someone correct me if I'm wrong).
