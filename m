From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 20:31:49 +0000
Message-ID: <201562.rc1028490477@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028274228@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028274228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028490477
X-GitHub-Login: znewman01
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

Yeah, much more common IME make a derivation containing your configuration.

See e.g. https://github.com/NixOS/nixpkgs/blob/c650250e5d094f3548f50d484273a5f760a458d7/nixos/modules/services/monitoring/bosun.nix#L8
