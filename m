From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overleaf: init at 4.2 & nixos/overleaf: init
Date: Sun, 19 Feb 2023 00:07:49 +0000
Message-ID: <216889.rc1111127597@nixpkgs.nixlore.dev>
In-Reply-To: <216889@nixpkgs.nixlore.dev>
References: <216889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216889#discussion_r1111127597
X-GitHub-Login: RaitoBezarius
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

How feasible is it you think we can send a upstream patch for those?
