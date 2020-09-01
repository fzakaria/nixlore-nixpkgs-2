From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hspell: fix cross-platform build issues
Date: Tue, 01 Sep 2020 21:57:21 +0000
Message-ID: <96896.rc481454978@nixpkgs.nixlore.dev>
In-Reply-To: <96896.rc481454517@nixpkgs.nixlore.dev>
References: <96896@nixpkgs.nixlore.dev> <96896.rc481454517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96896#discussion_r481454978
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hspell/default.nix b/pkgs/development/libraries/hspell/default.nix
> @@ -1,27 +1,62 @@
> [...]
> +      platforms = platforms.all;
> +      license = licenses.gpl2;
> +      maintainers = [ maintainers.kampka ];
> +    };
>    };
> -}
> +
> +  bootstrap = stdenv.mkDerivation (mkDrv{ pname = "hspell-bootstrap"; } // {

But building a bootstrap like this is not idiomatic, since lots of other packages have a native executable that they build correctly.
