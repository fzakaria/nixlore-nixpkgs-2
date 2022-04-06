From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Wed, 06 Apr 2022 16:53:19 +0000
Message-ID: <167556.rc844173709@nixpkgs.nixlore.dev>
In-Reply-To: <167556.patch.35b7d7636aa5@nixpkgs.nixlore.dev>
References: <167556@nixpkgs.nixlore.dev> <167556.patch.35b7d7636aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167556#discussion_r844173709
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -1,47 +1,70 @@
> [...]
> +let
> +  main = ./main.go;
> +  gomod = ./go.mod;
> +  # Upstream PR: https://github.com/tinygo-org/tinygo/pull/2751.
> +  go117patch = ./go117.patch;
> +  clang-envpatch = substituteAll {
> +    src = ./clang-env.patch;
> +    libclang_inc = "${libclang.lib}/lib/clang/${lib.getVersion libclang}/include";

A less ugly way of adding libclang as a `-isystem` path without patching the source is welcome.
