From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Thu, 24 Jun 2021 18:11:11 +0000
Message-ID: <127948.rc658176048@nixpkgs.nixlore.dev>
In-Reply-To: <127948.patch.c454c6855ee7@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev> <127948.patch.c454c6855ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#discussion_r658176048
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -1,22 +1,33 @@
> [...]
>    };
>  
>    strictDeps = true;
> -  nativeBuildInputs = [ makeWrapper clang chez ];
> -  buildInputs = [ chez ];
> +  nativeBuildInputs = [ makeWrapper clang ]
> +    ++ lib.optional stdenv.isDarwin [ zsh ];
> +  propagatedNativeBuildInputs = [ chez racket ];

```suggestion
  # We do not add any propagatedNativeBuildInputs because
  # we do not want the executables idris2 produces to depend on the nix-store.
  # As such, it is left to the user to guarantee chez and/or racket are available
  # in the path during execution of programs compiled with idris2.
```
