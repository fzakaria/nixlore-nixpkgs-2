From: "higebu" <higebu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gobgpd: init at 2.26.0
Date: Tue, 06 Apr 2021 06:49:58 +0000
Message-ID: <111316.rc607569009@nixpkgs.nixlore.dev>
In-Reply-To: <111316.rc607055078@nixpkgs.nixlore.dev>
References: <111316@nixpkgs.nixlore.dev> <111316.rc607055078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111316#discussion_r607569009
X-GitHub-Login: higebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gobgpd.nix b/nixos/modules/services/networking/gobgpd.nix
> @@ -0,0 +1,73 @@
> [...]
> +        }
> +      '';
> +    };
> +  };
> +
> +  config = mkIf (cfg.enable) {
> +    environment.systemPackages = [ cfg.package ];
> +    environment.etc."gobgpd.conf".source = format.generate "gobgpd.conf" cfg.settings;

Changed to generated configuration file path instead of under `/etc`.
