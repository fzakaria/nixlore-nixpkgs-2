From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfd: add libintl dependency for darwin.
Date: Wed, 22 Sep 2021 06:53:10 +0000
Message-ID: <138545.rc713641547@nixpkgs.nixlore.dev>
In-Reply-To: <138545.rc713511521@nixpkgs.nixlore.dev>
References: <138545@nixpkgs.nixlore.dev> <138545.rc713511521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138545#discussion_r713641547
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbfd/default.nix b/pkgs/development/libraries/libbfd/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation {
>  
>    strictDeps = true;
>    nativeBuildInputs = [ autoreconfHook bison ];
> -  buildInputs = [ libiberty zlib.dev ];
> +  buildInputs = [ libiberty zlib ] ++ lib.optionals stdenv.isDarwin [ gettext ];

I kept the conditional because libintl doesn't seem to be needed on musl for some reason.
