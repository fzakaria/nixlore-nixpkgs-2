From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Sun, 14 May 2023 20:19:33 +0000
Message-ID: <229551.rc1193203615@nixpkgs.nixlore.dev>
In-Reply-To: <229551.rc1193193555@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.rc1193193555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1193203615
X-GitHub-Login: aidalgol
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

yarn does pruning automatically (see the help for [yarn prune](https://classic.yarnpkg.com/lang/en/docs/cli/prune/).  If upstream specified which of its dependencies were only needed at build-time, then your suggestion would work (and is what I do in [the derivation for heroic](https://github.com/NixOS/nixpkgs/blob/b9f18832c1256ab6f86bdcdf7bd83ddb70af9372/pkgs/games/heroic/default.nix#L68)).
