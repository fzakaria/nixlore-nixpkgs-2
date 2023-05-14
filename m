From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Sun, 14 May 2023 20:36:18 +0000
Message-ID: <229551.rc1193205459@nixpkgs.nixlore.dev>
In-Reply-To: <229551.rc1193193555@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.rc1193193555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1193205459
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    yarn --offline quasar build --mode electron --skip-pkg
> +
> +    # Remove large directories in node_modules that are not needed at runtime.

They do have a `devDependencies` section in their package.json, is that what you mean by separating the dependencies?
