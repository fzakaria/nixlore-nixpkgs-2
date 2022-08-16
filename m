From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: build builtins on darwin
Date: Tue, 16 Aug 2022 16:15:19 +0000
Message-ID: <186575.rc946987706@nixpkgs.nixlore.dev>
In-Reply-To: <186575.rc946781918@nixpkgs.nixlore.dev>
References: <186575@nixpkgs.nixlore.dev> <186575.rc946781918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186575#discussion_r946987706
X-GitHub-Login: stephank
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

The armv7l patch below this was specifically made conditional in https://github.com/NixOS/nixpkgs/commit/d616ae8c6de5294cbd7db2431325f6b5387a4262

But I think the idea is to avoid Darwin stdenv rebuilds? And I'm not sure how much we care about other rebuilds. So the Darwin patches could be made non-optional.
