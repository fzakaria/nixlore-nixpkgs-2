From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt-5: add buildPackages.stdenv.cc to nativeBuildInputs
Date: Sat, 18 Mar 2023 15:33:58 +0000
Message-ID: <220310.rc1141036482@nixpkgs.nixlore.dev>
In-Reply-To: <220310.patch.cfa4de59bf96@nixpkgs.nixlore.dev>
References: <220310@nixpkgs.nixlore.dev> <220310.patch.cfa4de59bf96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310#discussion_r1141036482
X-GitHub-Login: SuperSandro2000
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

Can we patch that?

Why do we need this in the wrapper and package?
