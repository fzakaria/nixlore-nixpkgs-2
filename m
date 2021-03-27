From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimarkdown: 4.7.1 -> 6.6.0
Date: Sat, 27 Mar 2021 21:59:09 +0000
Message-ID: <117818.rc602797192@nixpkgs.nixlore.dev>
In-Reply-To: <117818.patch.2d4ee2d79b5d@nixpkgs.nixlore.dev>
References: <117818@nixpkgs.nixlore.dev> <117818.patch.2d4ee2d79b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117818#discussion_r602797192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/multimarkdown/default.nix b/pkgs/tools/typesetting/multimarkdown/default.nix
> @@ -1,25 +1,34 @@
> [...]
> +    hash = "sha256-emJbY0wucoc/GdjlILoeqjwuwuPpTjXTqZN0gUKOyLg=";
>    };
>  
> -  preBuild = ''
> -    substituteInPlace enumsToPerl.pl --replace "/usr/bin/perl" "${perl}/bin/perl"
> +  postPatch = ''
> +    substituteInPlace tools/enumsToPerl.pl \
> +      --replace "/usr/bin/perl" "${perl}/bin/perl"

Please use patch shebangs.
