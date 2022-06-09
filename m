From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Thu, 09 Jun 2022 17:18:57 +0000
Message-ID: <176892.rc893770818@nixpkgs.nixlore.dev>
In-Reply-To: <176892.rc892629482@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.rc892629482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r893770818
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13557,9 +13557,10 @@ with pkgs;
>  
>    mozart2 = callPackage ../development/compilers/mozart {
>      emacs = emacs-nox;
> -    jre_headless = jre8_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
>    };
>  
> +  mozart2WithGui = callPackage ../development/compilers/mozart { };
> +

We talked about this in a call. The conclusion was that mozart2 should have an `-unwrapped` version which just contains the compilation, depending on `emacs-nox` for the build. Then there can be a normal, wrapped version which does the `OZEMACS` env var wrapping with a normal emacs, which is currently happening in the `fixupPhase`.

By doing this, hydra will only have to compile a single version, and it's easier to use a custom emacs during runtime
