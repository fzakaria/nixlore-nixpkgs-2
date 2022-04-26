From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: call toString within hasInfix
Date: Tue, 26 Apr 2022 20:21:27 +0000
Message-ID: <170090.rc859111796@nixpkgs.nixlore.dev>
In-Reply-To: <170090.patch.7b5be1a0f8e8@nixpkgs.nixlore.dev>
References: <170090@nixpkgs.nixlore.dev> <170090.patch.7b5be1a0f8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170090#discussion_r859111796
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -251,6 +251,31 @@ runTests {
> [...]
> +    expected = true;
> +  };
> +
> +  testHasInfixPath = {
> +    expr = hasInfix "tests" ./.;
> +    expected = true;
> +  };
> +

```suggestion
  
  testHasInfixPathStoreDir = {
    expr = hasInfix builtins.storeDir ./.;
    expected = true;
  };

```

String coercions in Nix are tricky.
