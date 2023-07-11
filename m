From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Tue, 11 Jul 2023 16:55:03 +0000
Message-ID: <237439.rc1260010231@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1229733350@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1229733350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1260010231
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unit-files.nix b/pkgs/top-level/unit-files.nix
> @@ -0,0 +1,105 @@
> [...]
> +  # To improve this we make use of the fact that `//` is associative, allowing us to rearrange evaluation as a binary tree:
> +  #         / \         O(1 * (0.5nm + 0.5nm)) = O(nm)
> +  #      ⋰       ⋱      ... (log2(n) times)
> +  #    / \       / \    O(n / 4 * (2m + 2m))   = O(nm)
> +  #  /\   /\   /\   /\  O(n / 2 * (m + m))     = O(nm)
> +  # m  m m  m m  m m  m
> +  #
> +  # Giving a total complexity of only O(log2(n)nm)

I'm using `log` instead of `log2` now, but I think I like the original order more because it's more directly comparable to the $n^2m$ result above
