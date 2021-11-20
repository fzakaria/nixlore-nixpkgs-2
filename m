From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Sat, 20 Nov 2021 15:12:59 +0000
Message-ID: <146623.rc753684190@nixpkgs.nixlore.dev>
In-Reply-To: <146623@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#discussion_r753684190
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/p2pool.nix b/nixos/modules/services/misc/p2pool.nix
> @@ -0,0 +1,184 @@
> [...]
> +          ${optionalString cfg.lightMode "--light-mode"}
> +
> +          --loglevel ${toString cfg.logLevel}
> +
> +          ${optionalString cfg.noCache "--no-cache"}
> +          ${optionalString cfg.noColor "--no-color"}
> +        '';
> +        DynamicUser = lib.mkDefault false;

Wait, is this running as root? Why?
