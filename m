From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 08 Nov 2022 12:50:59 +0000
Message-ID: <194345.rc1016592916@nixpkgs.nixlore.dev>
In-Reply-To: <194345.patch.d1a2a16a3a02@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.patch.d1a2a16a3a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1016592916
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

```suggestion

    # Should not be able to build hello without the cache, to check the effectiveness of the test
    machine.fail("nix-build -A hello '<nixpkgs>' --option require-sigs false 2>&1")


```
