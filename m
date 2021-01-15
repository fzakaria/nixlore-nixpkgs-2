From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 15 Jan 2021 01:59:40 +0000
Message-ID: <109414.rc557815146@nixpkgs.nixlore.dev>
In-Reply-To: <109414.rc557799969@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.rc557799969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r557815146
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,130 @@
> [...]
> +        -static ${cfg.staticRootPath}'';
> +        Restart = "always";
> +        # Upstream Requirements
> +        LimitNOFILE = 65536;
> +      };
> +    };
> +
> +    users.users = mkIf (cfg.user == "galene") {

In fact you should not. See https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md for details. In summary you should include `isSystemUser = true;`.
