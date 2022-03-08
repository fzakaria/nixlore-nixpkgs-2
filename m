From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules/bundler-env: Replace makeWrapper with makeBinaryWrapper to make bundled ruby apps work on macOS
Date: Tue, 08 Mar 2022 16:37:41 +0000
Message-ID: <161298.rc821851432@nixpkgs.nixlore.dev>
In-Reply-To: <161298.rc821829131@nixpkgs.nixlore.dev>
References: <161298@nixpkgs.nixlore.dev> <161298.rc821829131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161298#discussion_r821851432
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
> @@ -118,7 +118,7 @@ let
>  
>        wrappedRuby = stdenv.mkDerivation {
>          name = "wrapped-ruby-${pname'}";
> -        nativeBuildInputs = [ makeWrapper ];
> +        nativeBuildInputs = [ makeBinaryWrapper ];

I think BSD-systems also have the same shebang issue as macOS, without having FreeBSD/OpenBSD etc readily available to test this on. 

By branching here on platform, if someone using Linux adds a `--run`-flag (or another flag which is supported by makeWrapper but not makeBinaryWrapper), they could break the wrappers on macOS without noticing and without breaking them on Linux.

By using the same wrapper type on both macOS and Linux, it means a change that causes a breakage on one platform will likely do so on other platforms as well - decreasing the chance that someone using Linux will break a package for macOS without noticing.
