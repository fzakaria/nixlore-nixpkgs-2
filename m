From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: Add parentheses where description is ambiguous
Date: Fri, 16 Sep 2022 08:03:28 +0000
Message-ID: <191353.rc972729603@nixpkgs.nixlore.dev>
In-Reply-To: <191353.rc972391830@nixpkgs.nixlore.dev>
References: <191353@nixpkgs.nixlore.dev> <191353.rc972391830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191353#discussion_r972729603
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -1206,4 +1206,49 @@ runTests {
> [...]
> +  testTypeDescriptionEitherEitherListOfBoolOrStringOrNumber = {
> +    expr = (with types; either (either (listOf bool) str) number).description;
> +    expected = "(list of boolean) or string or signed integer or floating point number";
> +  };
> +  testTypeDescriptionEitherNullOrBoolOrString = {
> +    expr = (with types; either (nullOr bool) str).description;
> +    expected = "null or boolean or string";
> +  };

> either (listof (either bool str)) int

(list of (boolean or string)) or signed integer

If you flip the `either` around, you get

signed integer or list of (boolean or string)
