From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Thu, 27 Oct 2022 07:01:55 +0000
Message-ID: <197185.rc1006474495@nixpkgs.nixlore.dev>
In-Reply-To: <197185.patch.1948179a74e8@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev> <197185.patch.1948179a74e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1006474495
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
> @@ -103,7 +104,14 @@ function fetchLockedDep(builtinFetchGit) {
> [...]
>      }
>  
> -    const [algo, hash] = integrity ? integrity.split('-') : ['sha1', sha1OrRev]
> +    // Pull out integrity hash, providing a default and using the "best" algorithm if there are multiple.
> +    let algo = "sha1";
> +    let hash = sha1OrRev;
> +    if (integrity) {
> +      const integrities = ssri.parse(integrity);

This looks good but apparently, it might choose unsupported hash type. Nix [supports](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHashAlgo) `sha1`, `sha256` and `sha512`, while [`ssri.parse`](https://github.com/npm/ssri#parse) can return ¿anything? (or `sha256`, `sha384`, and `sha512`) in strict mode).
