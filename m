From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Fri, 16 Dec 2022 23:41:00 +0000
Message-ID: <197185.rc1051238626@nixpkgs.nixlore.dev>
In-Reply-To: <197185.rc1006474495@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev> <197185.rc1006474495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1051238626
X-GitHub-Login: RaitoBezarius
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

Nevermind, was reading commit per commit
