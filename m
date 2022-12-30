From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Fri, 30 Dec 2022 13:09:53 +0000
Message-ID: <161815.rc1059382621@nixpkgs.nixlore.dev>
In-Reply-To: <161815.patch.769a76d6ba51@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.patch.769a76d6ba51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1059382621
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

To ease transition and offer escape hatches (as I know of one complicated NixOS module where it would have been great to have this), I wish this could be an actual option overrideable by the user who could just bypass `settings` and write the configuration file itself and the settings would be the defaults.

Plus, an assertion could be done to prevent settings & config file being written.

Once this is done, I think it would be fine to merge it. :)
