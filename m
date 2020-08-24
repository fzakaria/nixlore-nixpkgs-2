From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test: colour machine names
Date: Mon, 24 Aug 2020 08:59:53 +0000
Message-ID: <96152.rc475443074@nixpkgs.nixlore.dev>
In-Reply-To: <96152.rc475437886@nixpkgs.nixlore.dev>
References: <96152@nixpkgs.nixlore.dev> <96152.rc475437886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96152#discussion_r475443074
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

long term there is the rough plan to use python's logging frame work. a variant where a logger is injected into each machine's constructor would make a lot of sense, as this can be easily combined with coloring of machines.
