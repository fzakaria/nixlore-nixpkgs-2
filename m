From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sat, 29 May 2021 22:56:08 +0000
Message-ID: <124055.rc641992969@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc641992807@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc641992807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r641992969
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +    mkdir -p $out
> +    ln -sf ${yarnDeps}/node_modules assets/node_modules
> +    npm run deploy --prefix ./assets
> +    mix release plausible --no-deps-check --path $out
> +
> +    runHook postBuild
> +  '';

I would suggest to not override normal steps and just use the post step, if that's okay with you.
