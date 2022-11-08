From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 08 Nov 2022 17:48:00 +0000
Message-ID: <194345.rc1016945189@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1016592916@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1016592916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1016945189
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/binary-cache.nix b/nixos/tests/binary-cache.nix
> @@ -0,0 +1,62 @@
> [...]
> +    match = re.match(r"^StorePath: (/nix/store/[a-z0-9]*-hello-.*)$", narInfoContents, re.MULTILINE)
> +    if not match: raise Exception("Couldn't find hello store path in cache")
> +    storePath = match[1]
> +
> +    # Delete the store path
> +    machine.succeed("nix-store --delete " + storePath)
> +    machine.succeed("[ ! -d %s ] || exit 1" % storePath)
> +

I suppose you're right and the log grepping below makes up for this fact a bit, but I would rather not rely on that, because when it's not necessary to use the cache, some errors may be recovered from.

A simple test is better than a complicated one, and a setup where this assertion holds up would be simpler. I guess such simplification may not be feasible without 
 - https://github.com/NixOS/nix/pull/7087

I've tried to hide the references with an intermediate tar.gz derivation, but Nix was clever enough to rediscover them in my subsequent unpacking derivation.
