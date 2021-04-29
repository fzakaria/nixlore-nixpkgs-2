From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 29 Apr 2021 23:40:52 +0000
Message-ID: <119719.rc623494241@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615518401@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615518401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r623494241
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,272 @@
> [...]
> +
> +    with open('${cfg.seahubSecretKeyFile}') as f:
> +        SECRET_KEY = f.readline().rstrip()
> +
> +    ${cfg.seahubExtraConf}
> +  '';
> +
> +  seafRoot = "/var/lib/seafile"; # hardcode it due to dynamicuser

Can someone tell me why `DynamicUser` requires the directory to be hardcoded? I consider the state directory location root to be a rather important configuration parameter for an installation.
I myself prefer `/srv/seafile` as a location – at least for data – which is more in line with FHS conventions – which NixOS does not care about – than with Debian conventions – which NixOS shouldn't care about either.
