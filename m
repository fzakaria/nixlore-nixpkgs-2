From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 08 Nov 2022 16:57:44 +0000
Message-ID: <194345.rc1016893173@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1016592916@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1016592916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1016893173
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

@roberth the above doesn't make sense as written. This VM is set up with all the dependencies of `hello`, so it's expected that it will be able to build it. (Just as it does when building it in order to put it in the cache.)
