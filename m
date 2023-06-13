From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Tue, 13 Jun 2023 14:20:56 +0000
Message-ID: <237439.rc1228212869@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1228104849@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1228104849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1228212869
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

Unfortunate. We'd need a builtin like `concatAttrs` and maybe also `concatMapAttrs` for this then.

What about exposing your `binaryMerge` as `lib.concatAttrs`, so that a) people don't have to ad-hoc define it like done here and b) there is a greater chance of elevating this into a builtin later on?
