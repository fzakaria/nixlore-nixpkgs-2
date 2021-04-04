From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: patching out runtime variant detection, fix #114993
Date: Sun, 04 Apr 2021 21:52:11 +0000
Message-ID: <118490.rc606858269@nixpkgs.nixlore.dev>
In-Reply-To: <118490.patch.f21a491d3fe8@nixpkgs.nixlore.dev>
References: <118490@nixpkgs.nixlore.dev> <118490.patch.f21a491d3fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118490#discussion_r606858269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
> @@ -71,6 +71,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ fontconfig libffi libtool sqlite gsettings-desktop-schemas gtk3 ]
>      ++ lib.optionals stdenv.isDarwin [ libiconv CoreFoundation ncurses ];
>  
> +  patches = [ ./variant.patch ];

Can you add a comment why we need this?
