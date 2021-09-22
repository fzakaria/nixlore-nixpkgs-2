From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc48, gcc49: apply upstream fix for gcc-11
Date: Wed, 22 Sep 2021 19:49:32 +0000
Message-ID: <138979.rc714260177@nixpkgs.nixlore.dev>
In-Reply-To: <138979.patch.1db5bd741232@nixpkgs.nixlore.dev>
References: <138979@nixpkgs.nixlore.dev> <138979.patch.1db5bd741232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138979#discussion_r714260177
X-GitHub-Login: veprbl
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

```suggestion
        # gcc-11 compatibility
        (fetchpatch {
          name = "gcc4-char-reload.patch";
          url = "https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff_plain;h=d57c99458933a21fdf94f508191f145ad8d5ec58";
          includes = [ "gcc/reload.h" ];
          sha256 = "sha256-66AMP7/ajunGKAN5WJz/yPn42URZ2KN51yPrFdsxEuM=";
        })
      ];
```
