From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test: colour machine names
Date: Mon, 24 Aug 2020 08:50:54 +0000
Message-ID: <96152.rc475437886@nixpkgs.nixlore.dev>
In-Reply-To: <96152.patch.d7875caf76fb@nixpkgs.nixlore.dev>
References: <96152@nixpkgs.nixlore.dev> <96152.patch.d7875caf76fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96152#discussion_r475437886
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -88,6 +90,17 @@
> [...]
>  
> +# 31-36 inclusive are the main non-greyscale colours. we cycle them infinitely, just in case there are more than 6 machines
> +machine_colours_iter = (
> +    "\x1b[{}m".format(x) for x in itertools.cycle(reversed(range(31, 37)))
> +)
> +
> +
> +@functools.lru_cache()

i find it a bit unsound that a caching mechanism is used on a function that uses side effects.

How about making the `Machine` constructor pick a color from the iterator and then simply store that for its runtime?
