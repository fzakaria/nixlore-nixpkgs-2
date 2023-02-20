From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overleaf: init at 4.2 & nixos/overleaf: init
Date: Mon, 20 Feb 2023 11:32:27 +0000
Message-ID: <216889.rc1111827878@nixpkgs.nixlore.dev>
In-Reply-To: <216889.rc1111127597@nixpkgs.nixlore.dev>
References: <216889@nixpkgs.nixlore.dev> <216889.rc1111127597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216889#discussion_r1111827878
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/overleaf/default.nix b/pkgs/servers/overleaf/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +    chmod +rw yarn.lock
> +    cp ${./package.json} package.json
> +
> +    # Replace hard-coded values in settings by environment variables
> +    find . -type f -not -path '*/\.*' -exec sed -E -i "s|SHARELATEX_|OVERLEAF_|g" {} +
> +    (
> +      cd server-ce/config
> +      sed -E -i "s!'dockerhost',!undefined,\n      path: process.env.OVERLEAF_REDIS_PATH || undefined,!" ./settings.js

Probably not feasible, we are kinda tweaking the files they use to create their docker image: we replace the ``SHARELATEX_*`` env variables by ``OVERLEAF_*``, this is just cosmetic not to confuse the module users.
We also tweak the ``settings.js`` for more customizations. The overleaf ``settings.js`` file assumes running into docker and doesn't expose all options (for example when not running in a docker, it is nice to be able to change to web interface port, the port 3000 could be used by something else). The other alternative to using this script would be to commit our own ``settings.js`` to nixpkgs, which would be cleaner in my opinion but would have to merge conflicts at each update.
