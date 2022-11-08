From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 08 Nov 2022 18:25:30 +0000
Message-ID: <194345.rc1016980224@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1016592916@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1016592916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1016980224
X-GitHub-Login: thomasjm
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

Maybe a way to ensure that `hello` isn't being built from scratch when using the cache is to remove the input derivation stuff from the Nix store after the cache is built. But that goes back to the question I had before about how you can remove such store path(s) given they're GC roots in the NixOS environment.

I think the log grepping is a pretty good test, the only thing I feel a little bad about is that it may be brittle if log output changes.
