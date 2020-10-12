From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fujprog: 4.6 -> 4.8
Date: Mon, 12 Oct 2020 20:05:13 +0000
Message-ID: <99995.rc503507340@nixpkgs.nixlore.dev>
In-Reply-To: <99995.rc503471323@nixpkgs.nixlore.dev>
References: <99995@nixpkgs.nixlore.dev> <99995.rc503471323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99995#discussion_r503507340
X-GitHub-Login: danieldk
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

Perhaps confusingly, there is `lib.optional`, which takes a single value and `lib.optionals` which takes a list.
