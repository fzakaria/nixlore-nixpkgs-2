From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: unstable-2018-09-07 -> 9.0.0
Date: Tue, 26 Jul 2022 21:36:13 +0000
Message-ID: <178749.rc930433156@nixpkgs.nixlore.dev>
In-Reply-To: <178749.patch.0bae8e87bbe6@nixpkgs.nixlore.dev>
References: <178749@nixpkgs.nixlore.dev> <178749.patch.0bae8e87bbe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178749#discussion_r930433156
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmscon/default.nix b/pkgs/os-specific/linux/kmscon/default.nix
> @@ -1,46 +1,66 @@
> [...]
> +      url = "https://github.com/Aetf/kmscon/commit/b65f4269b03de580923ab390bde795e7956b633f.patch";
> +      sha256 = "sha256-ngflPwmNMM/2JzhV+hHiH3efQyoSULfqEywzWox9iAQ=";
> +    })
> +  ];
> +
> +  # _FORTIFY_SOURCE requires compiling with optimization (-O)
> +  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-O"
> +    + " -Wno-error=maybe-uninitialized"; # https://github.com/Aetf/kmscon/issues/49

In my opinion, downstream packagers should never compile with Werror, since it can break on compiler updates. That's ubdesirable since a compiler update (generally) won't make the source code less safe in any way. And the compiler shouldn't be assumed anyway since different distros may use different compilers.
