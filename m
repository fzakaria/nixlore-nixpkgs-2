From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfd: add libintl dependency for darwin.
Date: Wed, 22 Sep 2021 09:20:16 +0000
Message-ID: <138545.rc713755466@nixpkgs.nixlore.dev>
In-Reply-To: <138545.rc713511521@nixpkgs.nixlore.dev>
References: <138545@nixpkgs.nixlore.dev> <138545.rc713511521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138545#discussion_r713755466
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

Ok looks like you're right, we should update the libintl definition. The O.G. libintlOrEmpty did this correctly:
https://github.com/NixOS/nixpkgs/blob/8a9595cfc03e00c1b4883cb001c9ee63a18edc1e/pkgs/top-level/aliases.nix#L424
https://github.com/NixOS/nixpkgs/pull/37012#issuecomment-373187336
