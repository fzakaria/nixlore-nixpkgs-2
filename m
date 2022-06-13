From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Mon, 13 Jun 2022 15:06:39 +0000
Message-ID: <176892.rc895834921@nixpkgs.nixlore.dev>
In-Reply-To: <176892.rc892629482@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.rc892629482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r895834921
X-GitHub-Login: malbarbo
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

Thanks for the feedback. I have taken the approach described by @infinisil. I take some care to only install `.desktop` and icon files in the gui derivation.
