From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 20:06:14 +0000
Message-ID: <201562.rc1028471450@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028274228@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028274228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028471450
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -0,0 +1,77 @@
> [...]
> +        config_refresh = "10";
> +      };
> +      type = types.attrsOf types.str;
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.etc = {

Yeah I suppose it could be and that is likely the more NixOS way. I'll look for example of how this is done in other modules.
