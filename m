From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comby: 1.5.1 -> 1.7.0
Date: Sat, 25 Sep 2021 11:19:48 +0000
Message-ID: <139408.rc716028777@nixpkgs.nixlore.dev>
In-Reply-To: <139408.patch.54051ba41855@nixpkgs.nixlore.dev>
References: <139408@nixpkgs.nixlore.dev> <139408.patch.54051ba41855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139408#discussion_r716028777
X-GitHub-Login: kevincox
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

Why can't we sub in the path of the built binary? We do know that it is going to end up at `$out/bin/comby`. It would be nice to have some basic tests that run the result.
