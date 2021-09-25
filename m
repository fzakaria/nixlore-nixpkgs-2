From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comby: 1.5.1 -> 1.7.0
Date: Sat, 25 Sep 2021 12:26:20 +0000
Message-ID: <139408.rc716035519@nixpkgs.nixlore.dev>
In-Reply-To: <139408.rc716028777@nixpkgs.nixlore.dev>
References: <139408@nixpkgs.nixlore.dev> <139408.rc716028777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139408#discussion_r716035519
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
> @@ -41,9 +51,21 @@ let
> [...]
> +  # tests have to be removed before building otherwise installPhase will fail
> +  # cli tests expect a path to the built binary
> +  preBuild = ''
> +    substituteInPlace test/common/dune \
> +      --replace "test_cli_list" "" \
> +      --replace "test_cli_helper" "" \
> +      --replace "test_cli" ""
> +    rm test/common/{test_cli_list,test_cli_helper,test_cli}.ml

you're right of course.
the build phase produces a binary somewhere in a `_build` directory. it's just a matter of testing different paths I think.
the installPhase seems to know where that binary is and move it into the $out.
