From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 14 Jun 2023 14:51:03 +0000
Message-ID: <237439.rc1229750426@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1229732651@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1229732651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1229750426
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

It's pretty clear that the point here is that the constants in O are «roughly» the same, and then we want the bottom to say 2m
