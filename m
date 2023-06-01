From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.findFirst`: Add tests and make lazier
Date: Thu, 01 Jun 2023 17:24:04 +0000
Message-ID: <235267.rc1213464521@nixpkgs.nixlore.dev>
In-Reply-To: <235267.patch.9790e70150c8@nixpkgs.nixlore.dev>
References: <235267@nixpkgs.nixlore.dev> <235267.patch.9790e70150c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235267#discussion_r1213464521
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -518,6 +518,30 @@ runTests {
> [...]
> +
> +  testFindFirstEmpty = {
> +    expr = findFirst (x: x > 3) null [];
> +    expected = null;
> +  };
> +
> +  testFindFirstLazy = {
> +    expr = findFirst (x: x == 1) 7 [ 1 (throw "list elements after the match must not be evaluated") ];

```suggestion
    expr = findFirst (x: x == 1) 7 [ 1 (abort "list elements after the match must not be evaluated") ];
```

I forgot that this is better. Now the main code can't catch it anymore.
