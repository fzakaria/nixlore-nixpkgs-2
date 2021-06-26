From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 23:10:11 +0000
Message-ID: <126531.rc659236143@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc659225274@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc659225274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659236143
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/vikunja/frontend.nix b/pkgs/servers/web-apps/vikunja/frontend.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [ frontend-modules yarn ];
> +
> +  buildPhase = ''
> +    # Cannot use symlink or postcss-loader will crap out
> +    cp -r ${frontend-modules}/libexec/vikunja-frontend/node_modules/ .
> +    yarn --offline run build
> +    # Unfortunately, this needs to be hardcoded at build.

What do you think I should do? I think that is the best solution (with maybe changing the comment).
