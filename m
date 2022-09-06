From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 06 Sep 2022 10:55:47 +0000
Message-ID: <189977.rc963564479@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc963525881@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc963525881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r963564479
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -59,8 +60,9 @@ stdenv.mkDerivation {
>      # extra `/`.
>      ./normalize-var.patch
>      ../../common/compiler-rt/libsanitizer-no-cyclades-11.patch
> -  ] ++ lib.optional stdenv.hostPlatform.isAarch32 ./armv7l.patch;
> -
> +    ../../common/compiler-rt/darwin-plistbuddy-workaround.patch
> +    ./armv7l.patch

See: https://github.com/NixOS/nixpkgs/pull/186575#pullrequestreview-1074122694
