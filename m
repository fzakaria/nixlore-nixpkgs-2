From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fonttools: 4.21.1 -> 4.26.2; psautohint: 2.3.0 -> 2.3.1; afdko: 3.5.1 -> 3.7.1; nototools: 0.2.13 -> 0.2.16
Date: Thu, 28 Oct 2021 19:04:46 +0000
Message-ID: <140650.rc738672018@nixpkgs.nixlore.dev>
In-Reply-To: <140650.rc738567764@nixpkgs.nixlore.dev>
References: <140650@nixpkgs.nixlore.dev> <140650.rc738567764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140650#discussion_r738672018
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
> @@ -1,38 +1,60 @@
> [...]
> +    "leaveBuildDirectory"
>    ];
>  
> -  nativeBuildInputs = [ setuptools-scm ];
> +  # we can't use preBuild for this since ninjaBuildPhase executes it
> +  leaveBuildDirectory = ''
> +    cd "$NIX_BUILD_TOP/$sourceRoot"
> +  '';

No, unfortunately that has to be executed between the ninja build phase and the regular python build phase. There doesn't seem to be a hook that is used by the ninja setup hook, but ignored by `buildPythonPackage`'s `buildPhase`.
