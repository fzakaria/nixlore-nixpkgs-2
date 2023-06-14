From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 14 Jun 2023 14:40:17 +0000
Message-ID: <237439.rc1229733350@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1229733350
X-GitHub-Login: RaitoBezarius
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

nit(mathematician): `O(mn log n)`
