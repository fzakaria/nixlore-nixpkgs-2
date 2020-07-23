From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exim: add DMARC support
Date: Thu, 23 Jul 2020 21:32:44 +0000
Message-ID: <93357.rc459740295@nixpkgs.nixlore.dev>
In-Reply-To: <93357.rc456880450@nixpkgs.nixlore.dev>
References: <93357@nixpkgs.nixlore.dev> <93357.rc456880450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93357#discussion_r459740295
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopendmarc/default.nix b/pkgs/development/libraries/libopendmarc/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, libmilter }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libopendmarc";

done. I think this will mainly be used as a library, which is why I chose `development/libraries` instead of `tools`. Lots of "libraries", e.g. openssl, ship tools and example binaries, but they're still in this folder.
