From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Fri, 22 Sep 2023 08:54:41 +0000
Message-ID: <256544.rc1334097442@nixpkgs.nixlore.dev>
In-Reply-To: <256544.patch.dd72ff27f783@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.patch.dd72ff27f783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1334097442
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -708,7 +740,7 @@ runTests {
>        # should just return the initial value
>        emptySet = foldlAttrs (throw "function not needed") 123 { };
>        # should just evaluate to the last value
> -      accNotNeeded = foldlAttrs (_acc: _name: v: v) (throw "accumulator not needed") { z = 3; a = 2; };
> +      valuesNotNeeded = foldlAttrs (acc: _name: _v: acc) 3 { z = throw "value z not needed"; a = throw "value a not needed"; };

`foldlAttrs`?
The name doesn't look like a strict function's name...
I guess we might still apply the same reasoning here, but I don't like that it isn't `foldl'Attrs`. I guess not a lot of people would use it in a lazy way, so I guess I won't make a fuss, but this change should be noted in the release notes too.
