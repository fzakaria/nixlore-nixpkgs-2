From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fujprog: 4.6 -> 4.8
Date: Mon, 12 Oct 2020 19:32:18 +0000
Message-ID: <99995.rc503492318@nixpkgs.nixlore.dev>
In-Reply-To: <99995.rc503471323@nixpkgs.nixlore.dev>
References: <99995@nixpkgs.nixlore.dev> <99995.rc503471323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99995#discussion_r503492318
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/fujprog/default.nix b/pkgs/development/tools/misc/fujprog/default.nix
> @@ -25,13 +26,14 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      libftdi1
>      libusb-compat-0_1
> -  ];
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin IOKit;

Fixed. Thank you, and no worries! Yes, I saw some that used optional deps added this way within a list in the source tree and some without. Makes sense that list concatenate should require a list predicate.
