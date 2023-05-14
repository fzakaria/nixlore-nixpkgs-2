From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Sun, 14 May 2023 18:42:12 +0000
Message-ID: <229551.rc1193191491@nixpkgs.nixlore.dev>
In-Reply-To: <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1193191491
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    # Workaround for webpack bug
> +    # https://github.com/webpack/webpack/issues/14532
> +    export NODE_OPTIONS="--openssl-legacy-provider"
> +    export HOME=$(mktemp -d)

Is there perhaps a project-wide config that we can use to set the offline cache instead of making a home folder and setting it user-wide?
