From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.17 -> 3.1.24
Date: Wed, 14 Dec 2022 02:43:37 +0000
Message-ID: <206005.rc1047955336@nixpkgs.nixlore.dev>
In-Reply-To: <206005.patch.fc35c4e9766f@nixpkgs.nixlore.dev>
References: <206005@nixpkgs.nixlore.dev> <206005.patch.fc35c4e9766f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206005#discussion_r1047955336
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -2,31 +2,39 @@
> [...]
> -    yarnNix = ./yarn.nix;
> +    inherit pname version src;
> +
> +    npmDepsHash = "sha256-ejuHR2BpAUStWjuvQuGE6ko4byF4GBl6FJBshxlknQk=";
> +
> +    # Do not build.
> +    buildPhase = ''
> +      echo no build

I guess `dontNpmBuild = true; dontBuild = true;` would work here?
