From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Sat, 31 Dec 2022 01:07:00 +0000
Message-ID: <161815.rc1059560496@nixpkgs.nixlore.dev>
In-Reply-To: <161815.rc1059382621@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.rc1059382621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1059560496
X-GitHub-Login: RaitoBezarius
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

I think it's more or less fine, the only problem with the current solution is that it's not clear we can sidestep completely all the settings, but I think it's fine for now.
