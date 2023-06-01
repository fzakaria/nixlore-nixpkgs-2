From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.findFirst`: Add tests and make lazier
Date: Thu, 01 Jun 2023 17:22:17 +0000
Message-ID: <235267.rc1213462735@nixpkgs.nixlore.dev>
In-Reply-To: <235267.patch.9790e70150c8@nixpkgs.nixlore.dev>
References: <235267@nixpkgs.nixlore.dev> <235267.patch.9790e70150c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235267#discussion_r1213462735
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -518,6 +518,30 @@ runTests {
> [...]
> +    expected = 6;
> +  };
> +
> +  testFindFirstExample2 = {
> +    expr = findFirst (x: x > 9) 7 [ 1 6 4 ];
> +    expected = 7;
> +  };
> +

The code has a lot of potential for off by one errors now. Could you add some more happy cases, not just with the match in the middle, because that might be the easy case so to speak. Also extra cases for lengths 1 and 2 wouldn't hurt.
