From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 14 Jun 2023 13:43:05 +0000
Message-ID: <237439.rc1229644375@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1228104849@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1228104849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1229644375
X-GitHub-Login: piegamesde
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

Oh, I didn't know `concatMapAttrs` was actually a thing in `lib`, the one I was describing was some made-up thing with a made-up name. The difference between the two ist, that the one in nixpkgs takes an attribute set as input while what we currently need is a list as input.
