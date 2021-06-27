From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sun, 27 Jun 2021 11:33:39 +0000
Message-ID: <126531.rc659307252@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc659225274@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc659225274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659307252
X-GitHub-Login: kolaente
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

I think this is fine. It could be changed later on, but for now it is fine.
