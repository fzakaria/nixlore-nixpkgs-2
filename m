From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluej: 5.0.3 -> 5.1.0
Date: Fri, 19 May 2023 18:09:59 +0000
Message-ID: <232391.rc1199241800@nixpkgs.nixlore.dev>
In-Reply-To: <232391.rc1199177085@nixpkgs.nixlore.dev>
References: <232391@nixpkgs.nixlore.dev> <232391.rc1199177085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232391#discussion_r1199241800
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/17.nix b/pkgs/development/compilers/openjdk/openjfx/17.nix
> @@ -14,6 +14,16 @@ let
> [...]
> +    url = "https://github.com/unicode-org/icu/releases/download/release-71-1/icu4c-71_1-data-bin-l.zip";
> +    hash = "sha256-pVWIy0BkICsthA5mxhR9SJQHleMNnaEcGl/AaLi5qZM=";
> +  };
> +
> +  fakeRepository = runCommand "icu-data-repository" {} ''
> +    mkdir -p $out/download/release-71-1
> +    cp ${icu-data} $out/download/release-71-1/icu4c-71_1-data-bin-l.zip
> +  '';

I used the version from the icu package to build the fake repository. This way the versions have to match.
