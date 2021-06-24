From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Thu, 24 Jun 2021 18:28:21 +0000
Message-ID: <127948.rc658187458@nixpkgs.nixlore.dev>
In-Reply-To: <127948.rc658176048@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev> <127948.rc658176048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#discussion_r658187458
X-GitHub-Login: fabianhjr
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

Changed the message a bit:
```
+  # We do not add any propagatedNativeBuildInputs because we do not want the
+  # executables idris2 produces to depend on the nix-store. As such, it is left
+  # to the user to guarantee chez (or any other codgen dependency) is available
+  # in the path during compilation of programs with idris2.
```
