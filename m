From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fujprog: 4.6 -> 4.8
Date: Thu, 08 Oct 2020 17:32:57 +0000
Message-ID: <99995.rc501893227@nixpkgs.nixlore.dev>
In-Reply-To: <99995.rc501516030@nixpkgs.nixlore.dev>
References: <99995@nixpkgs.nixlore.dev> <99995.rc501516030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99995#discussion_r501893227
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/fujprog/default.nix b/pkgs/development/tools/misc/fujprog/default.nix
> @@ -25,13 +26,13 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      libftdi1
>      libusb-compat-0_1
> -  ];
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin darwin.apple_sdk.frameworks.IOKit;

Thank you! Fixed.
