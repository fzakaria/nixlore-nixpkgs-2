From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sun, 23 May 2021 00:36:42 +0000
Message-ID: <124055.rc637467584@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.204d1b693fa7@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.204d1b693fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637467584
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    mkdir -p $out
> +    ln -sf ${yarnDeps}/node_modules assets/node_modules
> +    mix deps.compile --path $out --no-deps-check

deps.compile should already be done in the configure phase.

I'm not sure you need to override the whole buildPhase here.

Probably just adding a `postConfigure` steps with the yarn stuff should be enough
something like
```
ln -sf ${yarnDeps}/node_modules assets/node_modules
npm run deploy --prefix ./assets
mix phx.digest --no-deps-check
```
