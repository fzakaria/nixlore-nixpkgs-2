From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Wed, 08 Jun 2022 16:52:39 +0000
Message-ID: <176892.rc892629482@nixpkgs.nixlore.dev>
In-Reply-To: <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r892629482
X-GitHub-Login: layus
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

I am a bit bothered by this one. I think a wrapper around mozart2 to add emacs would be better. Actually, emacs-nox is used only to compile some elisp files. I do not think that this mozart2WithGui ensures that mozart2 finds emacs on boot. Mostly, this will bring emacs in the closure of this package, which will fix the dependency when you install it into your system, but probably not in a nix-shell or other convoluted environments.

So this duplicates an heavy build, where a wrapper would reuse the other build and ensure that emacs is in the path. What do you think ?
