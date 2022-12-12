From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.stdenv.hooks: add more tests
Date: Mon, 12 Dec 2022 23:28:21 +0000
Message-ID: <205623.rc1046491167@nixpkgs.nixlore.dev>
In-Reply-To: <205623.rc1046486459@nixpkgs.nixlore.dev>
References: <205623@nixpkgs.nixlore.dev> <205623.rc1046486459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205623#discussion_r1046491167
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

> This reordering may have side effects.

checking for those rn


>  Also I think you've accidentally removed the isLinux conditional.

that's intentional , because i fixed the fixme and want to not have a unneeded conditional
