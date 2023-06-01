From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.findFirst`: Add tests and make lazier
Date: Thu, 01 Jun 2023 17:23:29 +0000
Message-ID: <235267.rc1213463909@nixpkgs.nixlore.dev>
In-Reply-To: <235267.patch.9790e70150c8@nixpkgs.nixlore.dev>
References: <235267@nixpkgs.nixlore.dev> <235267.patch.9790e70150c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235267#discussion_r1213463909
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -518,6 +518,30 @@ runTests {
> [...]
> +
> +  testFindFirstBig = {
> +    expr = findFirst (x: x == 1000000) null (range 0 1000000);
> +    expected = 1000000;
> +  };
> +
> +  testFindFirstEmpty = {
> +    expr = findFirst (x: x > 3) null [];

```suggestion
    expr = findFirst (abort "when the list is empty, the predicate is not needed") null [];
```
