From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Fri, 30 Dec 2022 23:09:31 +0000
Message-ID: <161815.rc1059543861@nixpkgs.nixlore.dev>
In-Reply-To: <161815.rc1059382621@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.rc1059382621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1059543861
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -3,57 +3,58 @@
> [...]
> -      ${optionalString (cfg.controlAddr != null) "controlAddr=${cfg.controlAddr}"}
> -      ${toString (map (x: "NodeName=${x}\n") cfg.nodeName)}
> -      ${toString (map (x: "PartitionName=${x}\n") cfg.partitionName)}
> -      PlugStackConfig=${plugStackConfig}/plugstack.conf
> -      ProctrackType=${cfg.procTrackType}
> -      ${cfg.extraConfig}
> -    '';
> +  configFile = settingsFormat.generate "slurm.conf" cfg.settings;

OK, I think I see what you mean now. Maybe as it is right now, it is a good solution? Using an alternative  `configFile` adds more complexity as we need to define `StateSaveLocation` and `SlurmSpoolDir` separately, since they are needed by the service.
