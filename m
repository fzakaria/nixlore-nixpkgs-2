From: "shajra" <shajra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansifilter: extend build to include Darwin
Date: Sat, 27 Jun 2020 04:04:57 +0000
Message-ID: <91532.rc446481282@nixpkgs.nixlore.dev>
In-Reply-To: <91532.rc446099521@nixpkgs.nixlore.dev>
References: <91532@nixpkgs.nixlore.dev> <91532.rc446099521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91532#discussion_r446481282
X-GitHub-Login: shajra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ansifilter/default.nix b/pkgs/tools/text/ansifilter/default.nix
> @@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [ boost lua ];
>  
> +  postPatch = if !stdenv.isDarwin then "" else ''
> +    substituteInPlace src/makefile --replace CC=g++ CC=clang++
> +  '';

I could have just done the new "commit suggestion" feature, but instead I just force-pushed the exact same change to the branch.

@danieldk I tested this on both my Linux and Mac laptops.  It works fine.  Can you re-review this (and hopefully approve it)?

Thanks.
