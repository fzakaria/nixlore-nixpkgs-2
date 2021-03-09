From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: cross-compilation fixes
Date: Tue, 09 Mar 2021 01:18:08 +0000
Message-ID: <115195.rc589867980@nixpkgs.nixlore.dev>
In-Reply-To: <115195.patch.bee4bf5a4c11@nixpkgs.nixlore.dev>
References: <115195@nixpkgs.nixlore.dev> <115195.patch.bee4bf5a4c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115195#discussion_r589867980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
> @@ -83,197 +71,251 @@ let
> [...]
> +    buildPhase =
> +      # Configure the Nim compiler to use $CC and $CXX as backends
> +      # The compiler is configured by two configuration files, each with
> +      # a different DSL. The order of evaluation matters and that order
> +      # is not documented, so duplicate the configuration across both files.
> +      ''
> +        runHook preBuild
> +        cat >> config/config.nims << WTF

I would prefer if EOF for heredocs are used. That is more common and for everyone easy to spot.
