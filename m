From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Fri, 22 Sep 2023 08:49:50 +0000
Message-ID: <256544.rc1334090166@nixpkgs.nixlore.dev>
In-Reply-To: <256544.patch.dd72ff27f783@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.patch.dd72ff27f783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1334090166
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -505,6 +505,38 @@ runTests {
> [...]
> +
> +  # Make sure we don't get a stack overflow for large lists
> +  # This number of elements would notably cause a stack overflow if it was implemented without the `foldl'` builtin
> +  testFoldl'Large = {
> +    expr = foldl' (acc: el: acc + el) 0 (range 0 100000);
> +    expected = 5000050000;
> +  };
> +

Appreciating the large triangle.
