From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Mon, 24 May 2021 10:54:37 +0000
Message-ID: <124055.rc637860882@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637467257@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637467257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637860882
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    runHook preBuild
> +
> +    mkdir -p $out
> +    ln -sf ${yarnDeps}/node_modules assets/node_modules
> +    mix deps.compile --path $out --no-deps-check
> +    mix compile --no-deps-check --path $out
> +
> +    npm run deploy --prefix ./assets

The digest task is more for cache invalidation. If you don't run it, when an end user loads the website, there is a chance that it will just use the cached version. Digest gives a unique name that will make sure that a new version is downloaded when there is a need.
