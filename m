From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Tue, 16 Aug 2022 13:05:57 +0000
Message-ID: <161805.rc946753704@nixpkgs.nixlore.dev>
In-Reply-To: <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev> <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#discussion_r946753704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  # the only occurrence:
> +  # https://github.com/outline/outline/search?l=TypeScript&q=yarn
> +  patches = [ ./sequelize-command.patch ];
> +
> +  yarnOfflineCache = yarn2nix-moretea.importOfflineCache ./yarn.nix;
> +
> +  configurePhase = ''
> +    export HOME=$PWD/yarn_home

```suggestion
    export HOME=$(mktemp -d)/yarn_home
```
