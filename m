From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faq: init at unstable-2022-01-09
Date: Tue, 04 Jul 2023 06:55:54 +0000
Message-ID: <170286.rc1251577106@nixpkgs.nixlore.dev>
In-Reply-To: <170286.patch.b6defcaf9591@nixpkgs.nixlore.dev>
References: <170286@nixpkgs.nixlore.dev> <170286.patch.b6defcaf9591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170286#discussion_r1251577106
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faq/default.nix b/pkgs/development/tools/faq/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook preBuild
> +
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -L${pkgs.jq.lib}/lib -L${pkgs.oniguruma}/lib"
> +    cp ${pkgs.jq.dev}/include/*.h ./internal/jq
> +    make build
> +
> +    runHook postBuild
> +  '';

Reading upstream's `Makefile`, I understand why you included `git` - though it probably doesn't help you for the `FAQ_VERSION` variable there... Forget about upstream's `Makefile`, set the `buildFlags` manually using something like this:

```nix
  ldflags = [ "-s" "-w" "-X github.com/jzelinskie/faq/internal/version.Version=${version}" ];
```
