From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: build builtins on darwin
Date: Wed, 17 Aug 2022 12:27:08 +0000
Message-ID: <186575.rc947866742@nixpkgs.nixlore.dev>
In-Reply-To: <186575.rc946781918@nixpkgs.nixlore.dev>
References: <186575@nixpkgs.nixlore.dev> <186575.rc946781918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186575#discussion_r947866742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/compiler-rt/default.nix b/pkgs/development/compilers/llvm/git/compiler-rt/default.nix
> @@ -72,8 +73,12 @@ stdenv.mkDerivation {
> [...]
> -  ] # Prevent a compilation error on darwin
> -    ++ lib.optional stdenv.hostPlatform.isDarwin ./darwin-targetconditionals.patch
> +  ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      ../../common/compiler-rt/darwin-plistbuddy-workaround.patch
> +      # Prevent a compilation error on darwin
> +      ./darwin-targetconditionals.patch
> +    ]

> The armv7l patch below this was specifically made conditional in [d616ae8](https://github.com/NixOS/nixpkgs/commit/d616ae8c6de5294cbd7db2431325f6b5387a4262)

That would no longer apply when targeting staging because we need to rebuild it anyway already.

Applying the patches always makes it easier to notice when they no longer apply when updating on other platforms.
