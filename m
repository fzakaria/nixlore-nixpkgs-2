From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.65.2 -> 0.66.1, pin nodejs to 16_x
Date: Tue, 27 Sep 2022 10:54:58 +0000
Message-ID: <189868.c1259330300@nixpkgs.nixlore.dev>
In-Reply-To: <189868@nixpkgs.nixlore.dev>
References: <189868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189868#issuecomment-1259330300
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can indeed confirm that adding `export NODE_OPTIONS=--openssl-legacy-provider` to the `buildPhase` fixes it for me. e.g.
> 
> ```diff
> --- a/pkgs/servers/web-apps/outline/default.nix
> +++ b/pkgs/servers/web-apps/outline/default.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>  
>    buildPhase = ''
>      runHook preBuild
> -
> +    export NODE_OPTIONS=--openssl-legacy-provider
>      yarn config --offline set yarn-offline-mirror $yarnOfflineCache
>      fixup_yarn_lock yarn.lock
> ```

Nope, that doesn't work with node 16.17.
