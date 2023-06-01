From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.findFirst`: Add tests and make lazier
Date: Thu, 01 Jun 2023 10:12:05 +0000
Message-ID: <235267.rc1212919713@nixpkgs.nixlore.dev>
In-Reply-To: <235267.patch.9790e70150c8@nixpkgs.nixlore.dev>
References: <235267@nixpkgs.nixlore.dev> <235267.patch.9790e70150c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235267#discussion_r1212919713
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -518,6 +518,20 @@ runTests {
> [...]
> +
> +  testFindFirstExample2 = {
> +    expr = findFirst (x: x > 9) 7 [ 1 6 4 ];
> +    expected = 7;
> +  };
> +
> +  testFindFirstLazy = {
> +    expr = findFirst (x: x == 1) 7 [ 1 (throw "nope") ];

```suggestion
    expr = findFirst (x: x == 1) 7 [ 1 (throw "list elements after the match must not be evaluated") ];
```
