From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt-5: add buildPackages.stdenv.cc to nativeBuildInputs
Date: Tue, 21 Mar 2023 02:39:27 +0000
Message-ID: <220310.rc1142841388@nixpkgs.nixlore.dev>
In-Reply-To: <220310.rc1141036482@nixpkgs.nixlore.dev>
References: <220310@nixpkgs.nixlore.dev> <220310.rc1141036482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310#discussion_r1142841388
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -77,7 +79,11 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional (postgresql != null) postgresql;
>  
>    nativeBuildInputs = [ bison flex gperf lndir perl pkg-config which ]
> -    ++ lib.optionals stdenv.isDarwin [ xcbuild ];
> +    ++ lib.optionals stdenv.isDarwin [ xcbuild ]
> +    # `qtbase` expects to find `cc` (with no prefix) in the

I agree, there's a lot of ugliness in nixpkgs' `qt5` expressions.  But I am trying really hard not to undertake a rewrite-from-scratch of them here.
