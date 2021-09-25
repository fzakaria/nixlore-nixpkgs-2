From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comby: 1.5.1 -> 1.7.0
Date: Sat, 25 Sep 2021 12:33:57 +0000
Message-ID: <139408.rc716036343@nixpkgs.nixlore.dev>
In-Reply-To: <139408.rc716028777@nixpkgs.nixlore.dev>
References: <139408@nixpkgs.nixlore.dev> <139408.rc716028777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139408#discussion_r716036343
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

I'm just surprised that the location in the `_build` directory is not the location that the tests expect. I would assume that it is the standard OCaml stuff. Ah well. If you do figure it out I'd be happy to approve a follow-up patch 🙂
