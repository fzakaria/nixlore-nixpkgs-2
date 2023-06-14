From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 14 Jun 2023 13:33:58 +0000
Message-ID: <237439.rc1229631211@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1228104849@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1228104849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1229631211
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unit-files.nix b/pkgs/top-level/unit-files.nix
> @@ -0,0 +1,105 @@
> [...]
> +  # Approach     | cpuTime [ms] | gc.totalBytes [MB]
> +  # linear merge | 33.4 ± 4.8   | 126.075
> +  # concatMap    | 21.9 ± 2.6   |   5.824
> +  # binary merge | 16.6 ± 2.5   |   7.102
> +  #
> +  # The lowest evaluation time is achieved with the binary merge algorithm, even despite the slightly higher memory usage.
> +  # However if https://github.com/NixOS/nix/issues/7676 were implemented in the future, the concatMap-based approach could be much more performant.
> +  # Alternatively, other Nix builtins to speed up this computation would help too.

`concatMapAttrs` being a `foldl'`, it is very close to the _linear merge_ implementation, so I would not expect it to perform better as implemented. Turning it into an optimized primitive in nix itself may be worth it though.

> I'm unhappy about that name [`concatMapAttrs`]

I am to blame for that, see discussion in
 - https://github.com/NixOS/nixpkgs/pull/201527

I'd be open to discuss it there if you can think of a better name that follows a useful naming convention. It's less than a year old, so I think it's worth renaming _if_ it produces a significant improvement.
