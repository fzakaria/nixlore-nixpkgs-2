From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Sun, 14 May 2023 20:32:45 +0000
Message-ID: <229551.rc1193205095@nixpkgs.nixlore.dev>
In-Reply-To: <229551.rc1193191491@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.rc1193191491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1193205095
X-GitHub-Login: aidalgol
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

As far as I can tell, yarn expects to be able to write to the home directory at any arbitrary time, and aborts immediately if it is unable, so this is not just for user-wide settings.  `yarn config set` already sets the project-level configuration by default.
