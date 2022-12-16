From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Fri, 16 Dec 2022 23:42:18 +0000
Message-ID: <197185.rc1051240774@nixpkgs.nixlore.dev>
In-Reply-To: <197185.patch.1948179a74e8@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev> <197185.patch.1948179a74e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1051240774
X-GitHub-Login: RaitoBezarius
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

Weren't we supposed to use `hexDigest()` ?
