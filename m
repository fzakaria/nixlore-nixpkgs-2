From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rPackages.R_cache: fix build
Date: Mon, 11 Oct 2021 19:55:06 +0000
Message-ID: <129746.rc726533396@nixpkgs.nixlore.dev>
In-Reply-To: <129746.rc726111046@nixpkgs.nixlore.dev>
References: <129746@nixpkgs.nixlore.dev> <129746.rc726111046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129746#discussion_r726533396
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -640,6 +673,9 @@ let
>      "x12GUI"
>    ];
>  
> +  packagesRequiringHome = [
> +  ];
> +

Yes that's the idea, there's a bunch of packages that will be populated in there as soon as we work through the hydra build failures. Here's one: https://github.com/jbedo/nixpkgs/commit/e6bf94c61546111bb60aa56a549ea4a4d05eca22. I also agree it's better not to have the code reintroduced in the first commit that adds an override.
