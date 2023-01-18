From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.path.append: init
Date: Wed, 18 Jan 2023 15:25:26 +0000
Message-ID: <208887.rc1073684187@nixpkgs.nixlore.dev>
In-Reply-To: <208887.rc1072913051@nixpkgs.nixlore.dev>
References: <208887@nixpkgs.nixlore.dev> <208887.rc1072913051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208887#discussion_r1073684187
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/unit.nix b/lib/path/tests/unit.nix
> @@ -3,9 +3,42 @@
> [...]
> +      expected = /foo/bar;
> +    };
> +    testAppendExample4 = {
> +      expr = (builtins.tryEval (append "/foo" "bar")).success;
> +      expected = false;
> +    };
> +    testAppendExample5 = {
> +      expr = (builtins.tryEval (append /foo /bar)).success;

The documentation for `append` already has short explanations for all the examples, and the tests here just verify the output of those examples. I'll add a comment on the top to point out that these "Example[0-9]+" test cases correspond to the examples in the documentation.
