From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 20 Jul 2020 23:14:29 +0000
Message-ID: <92106.rc457743466@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc457290497@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc457290497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r457743466
X-GitHub-Login: ju1m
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

Using `[]` would not work here because it would not put the entry at all, but an empty entry is needed to disable the capabilities. If extensibility is a concern (but AFAIU it's not a concern in this case), `[""]` would do, since for instance `["", "CAP_NET_ADMIN"]` would disable all capabilities but `CAP_NET_ADMIN`.
