From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] lib.systems.parse: remove now-unnecessary windows hackery
Date: Wed, 16 Aug 2023 04:13:54 +0000
Message-ID: <249090.rc1295359969@nixpkgs.nixlore.dev>
In-Reply-To: <249090.patch.6d403ba1157b@nixpkgs.nixlore.dev>
References: <249090@nixpkgs.nixlore.dev> <249090.patch.6d403ba1157b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249090#discussion_r1295359969
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/triples.nix b/lib/tests/triples.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +    # start with the lists of known possibilities for each field
> +    (_: with lib.systems.parse; {
> +      cpu    = cpuTypes;
> +      vendor = vendors;
> +      kernel = kernels;
> +      abi    = abis;
> +    })

@Ericson2314 here is where the tests exhaustively enumerate the space of triples to be tested.  `examples.nix` is not involved in any way, shape, or form.  Note that since "missing" is a valid coordinate value for vendor, kernel, and abi this also enumerates *non-canonical* triples so they too get tested.  It tests not only parsing but also canonicalization.

This test suite won't stop you from putting totally bogus triples into `examples.nix`.  But it does stop the parser from *accepting* those bogus triples, so you won't be able to use `pkgsCross.bogus-entry` for anything without getting an error message.

I'd really like to get rid of these magic-lists-of-systems -- not only `examples.nix` but also `doubles.nix` which is approximately just as evil.  This PR was carefully crafted to avoid using *any* of those, so when the day comes that we can remove them nothing here breaks.
