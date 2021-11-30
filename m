From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nncp: 7.7.0 -> 8.0.2, add NixOS module
Date: Tue, 30 Nov 2021 12:38:28 +0000
Message-ID: <146011.rc759237174@nixpkgs.nixlore.dev>
In-Reply-To: <146011.patch.8d45e389e1da@nixpkgs.nixlore.dev>
References: <146011@nixpkgs.nixlore.dev> <146011.patch.8d45e389e1da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146011#discussion_r759237174
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nncp.nix b/nixos/modules/services/networking/nncp.nix
> @@ -0,0 +1,151 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf (programCfg.enable or daemonCfg.enable) {
> +
> +    programs.nncp.settings = {
> +      spool = mkDefault "/var/spool/nncp";
> +      log = mkDefault "/var/spool/nncp/log";

Can we not user directories favoured by `systemd` instead? `/var/lib/nncp` and `/var/log/nncp`? This gives us a few benefits when integrating with `systemd`.
