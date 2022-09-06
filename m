From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 06 Sep 2022 10:14:42 +0000
Message-ID: <189977.rc963526969@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r963526969
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/compiler-rt/default.nix b/pkgs/development/compilers/llvm/13/compiler-rt/default.nix
> @@ -62,9 +63,11 @@ stdenv.mkDerivation {
>      # ld-wrapper dislikes `-rpath-link //nix/store`, so we normalize away the
>      # extra `/`.
>      ./normalize-var.patch
> -  ] # Prevent a compilation error on darwin
> -    ++ lib.optional stdenv.hostPlatform.isDarwin ./darwin-targetconditionals.patch
> -    ++ lib.optional stdenv.hostPlatform.isAarch32 ./armv7l.patch;
> +    # Prevent a compilation error on darwin
> +    ./darwin-targetconditionals.patch

Also darwin-only.
