From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init duckling service
Date: Tue, 27 Apr 2021 03:02:40 +0000
Message-ID: <119672.rc620817118@nixpkgs.nixlore.dev>
In-Reply-To: <119672.rc615243816@nixpkgs.nixlore.dev>
References: <119672@nixpkgs.nixlore.dev> <119672.rc615243816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119672#discussion_r620817118
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckling.nix b/nixos/modules/services/misc/duckling.nix
> @@ -0,0 +1,64 @@
> [...]
> +          Port on which duckling will run.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users.users.duckling = {

Worth noting is that dynamic users can only write to `StateDirectory`, `LogsDirectory`, and `CacheDirectory` paths - all of which must exist under `/var/lib`. You might want to remove the `dataDir` option in this case, letting `systemd` take care of it via `serviceConfig.LogsDirectory = "duckling";`.
