From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Mon, 12 Jun 2023 23:01:26 +0000
Message-ID: <237439.rc1227324074@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1227320249@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1227320249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1227324074
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unit-files.nix b/pkgs/top-level/unit-files.nix
> @@ -0,0 +1,89 @@
> [...]
> +  baseDirectory = ../unit;
> +
> +  entries = readDir baseDirectory;
> +  shards = attrNames entries;
> +
> +  # Return the name mappings in a single shard
> +  # Type: String -> AttrsOf Path
> +  namesForShard = shard:

Lists unfortunately have the same performance characteristics as attribute sets: `++` has complexity $O(l + r)$ with $l$ and $r$ being the sizes of the left and right side respectively. So because you'd still need to `foldl'` the lists using `++`, it would give poorer performance again.
