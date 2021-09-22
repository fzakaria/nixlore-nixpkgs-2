From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc48, gcc49: apply upstream fix for gcc-11
Date: Wed, 22 Sep 2021 19:57:32 +0000
Message-ID: <138979.rc714265345@nixpkgs.nixlore.dev>
In-Reply-To: <138979.rc714260177@nixpkgs.nixlore.dev>
References: <138979@nixpkgs.nixlore.dev> <138979.rc714260177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138979#discussion_r714265345
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/4.8/default.nix b/pkgs/development/compilers/gcc/4.8/default.nix
> @@ -86,7 +86,9 @@ let majorVersion = "4";
>          ../struct-ucontext-4.8.patch
>          ../sigsegv-not-declared.patch
>          ../res_state-not-declared.patch
> -      ];
> +      ]
> +      # gcc-11 compatibility
> +      ++ [ ../char-reload-4.patch ];

Ah, so to clarify, we _can_ use fetchpatch here, as long as it isn't part of any platform's bootstrap chain, right?
