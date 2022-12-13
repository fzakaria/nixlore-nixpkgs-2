From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.stdenv.hooks: add more tests
Date: Tue, 13 Dec 2022 03:56:32 +0000
Message-ID: <205623.rc1046634538@nixpkgs.nixlore.dev>
In-Reply-To: <205623.rc1046486459@nixpkgs.nixlore.dev>
References: <205623@nixpkgs.nixlore.dev> <205623.rc1046486459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205623#discussion_r1046634538
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -57,28 +57,21 @@ argsStdenv@{ name ? "stdenv", preHook ? "", initialPath
> [...]
> +      ../../build-support/setup-hooks/prune-libtool-files.sh
>        ../../build-support/setup-hooks/reproducible-builds.sh
> -      # TODO use lib.optional instead
> -      (if hasCC then cc else null)
> -    ];
> +      ../../build-support/setup-hooks/set-source-date-epoch-to-latest.sh
> +      ../../build-support/setup-hooks/strip.sh
> +    ] ++ lib.optionals hasCC [ cc ];

built `sway` on x86-64-linux and compared the outputs with diffoscope
and currently building it on aarch64-linux native
EDIT llvm 14 compilation is broken on aarch64-linux so can't test sway there, instead i built zsh and it worked
