From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt-5: add buildPackages.stdenv.cc to nativeBuildInputs
Date: Thu, 09 Mar 2023 12:47:15 +0000
Message-ID: <220310.rc1130979610@nixpkgs.nixlore.dev>
In-Reply-To: <220310.rc1130977068@nixpkgs.nixlore.dev>
References: <220310@nixpkgs.nixlore.dev> <220310.rc1130977068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310#discussion_r1130979610
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -77,7 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional (postgresql != null) postgresql;
>  
>    nativeBuildInputs = [ bison flex gperf lndir perl pkg-config which ]
> -    ++ lib.optionals stdenv.isDarwin [ xcbuild ];
> +    ++ lib.optionals stdenv.isDarwin [ xcbuild ]
> +    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.stdenv.cc ];

Bracket was never started. As it is a single use, I usually use `lib.optional` without brackets. I have no opinion on `lib.optional` vs `lib.optionals`.  IIRC there was a debate on this once but I don't know if a consensus was reached.
