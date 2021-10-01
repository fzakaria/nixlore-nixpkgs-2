From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotify: 2.0.21 -> 2.1.0
Date: Fri, 01 Oct 2021 15:46:03 +0000
Message-ID: <140139.rc720356457@nixpkgs.nixlore.dev>
In-Reply-To: <140139.patch.920474b7f775@nixpkgs.nixlore.dev>
References: <140139@nixpkgs.nixlore.dev> <140139.patch.920474b7f775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140139#discussion_r720356457
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotify/ui.nix b/pkgs/servers/gotify/ui.nix
> @@ -10,16 +10,52 @@ yarn2nix-moretea.mkYarnPackage rec {
> [...]
>    buildPhase = ''
> +    export HOME=$(mktemp -d)
> +    export WRITABLE_NODE_MODULES="$(pwd)/tmp"
> +    mkdir -p "$WRITABLE_NODE_MODULES"
> +
> +    # react-scripts requires a writable node_modules/.cache, so we have to copy the symlink's contents back
> +    # into `node_modules/`.
> +    # See https://github.com/facebook/create-react-app/issues/11263

This comment is good but perhaps should be at the beginning of the `buildPhase`.
