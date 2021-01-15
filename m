From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 15 Jan 2021 02:00:55 +0000
Message-ID: <109414.rc557815535@nixpkgs.nixlore.dev>
In-Reply-To: <109414.rc557800090@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.rc557800090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r557815535
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,130 @@
> [...]
> +      };
> +    };
> +
> +    users.users = mkIf (cfg.user == "galene") {
> +      galene = {
> +        description = "galene Service";
> +        home = cfg.stateDir;
> +        createHome = true;

Do not use `createHome` to provision directories. It can have a number of problems associated with it.
