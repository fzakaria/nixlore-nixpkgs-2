From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 14 Jun 2023 14:55:24 +0000
Message-ID: <237439.rc1229757079@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1229732651@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1229732651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1229757079
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unit-files.nix b/pkgs/top-level/unit-files.nix
> @@ -0,0 +1,105 @@
> [...]
> +  #
> +  # but this has rather poor evaluation performance for a large number of shards.
> +  # This is because `l // r` has complexity O(l + r) with l and r being the number attributes on the left and right side respectively.
> +  # So e.g. if we have n shards each with m entries, the above fold would be evaluated like this:
> +  #     /\     O((n-1)m + m) = O(nm)
> +  #    ⋰  m    ... (n times)
> +  #   /\       O(2m + m)     = O(3m)
> +  #  /\ m      O(m + m)      = O(2m)

Only as long as your O(2m), O(3m)… O(nm) do not want to have the same constant.

Ideally it would even be `Θ(·)`, not `O(·)`…
