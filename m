From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Tue, 14 Jun 2022 17:51:14 +0000
Message-ID: <176892.rc897127072@nixpkgs.nixlore.dev>
In-Reply-To: <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r897127072
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13616,7 +13616,10 @@ with pkgs;
> [...]
>    mozart2 = callPackage ../development/compilers/mozart {
>      emacs = emacs-nox;
> -    jre_headless = jre8_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
> +  };
> +
> +  mozart2WithGui = callPackage ../development/compilers/mozart {
> +    installDesktop = true;
>    };

I'm not entirely sure on this, but I think we should expose two attributes here like this:

```nix
{

  mozart2-unwrapped = callPackage ../development/compilers/mozart/unwrapped.nix { };  

  mozart2 = callPackage ../development/compilers/mozart { };

}
```

This way the default is to have `mozart2` be wrapped with emacs, but for people who don't want that there's `mozart2-unwrapped`.
