From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Sat, 17 Dec 2022 22:06:08 +0000
Message-ID: <197185.rc1051489655@nixpkgs.nixlore.dev>
In-Reply-To: <197185.rc1051240774@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev> <197185.rc1051240774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1051489655
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
> @@ -46,37 +46,55 @@ function prefetchgit(url, rev) {
> [...]
> +  for (const key in integrities) {
> +    if (!/^sha(1|256|512)$/.test(key)) {
> +      delete integrities[key];
> +    }
> +  }
> +
> +  algo = integrities.pickAlgorithm();
> +  hash = integrities[algo][0].digest;

previously we were using hex digests because that's what is in the integrity line on the lock file, and the only processing we would do on that is splitting the digest and Algo.

however, since SSRI already parses the digests into base64, [jtojnar suggested](https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1006475038) we just use that format, since nix supports it. base64 is much more compact than base16, so it will save a little disk space for large yarn projects
