From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valgrind: disable on darwin
Date: Fri, 23 Oct 2020 08:46:25 +0000
Message-ID: <101442.rc510731509@nixpkgs.nixlore.dev>
In-Reply-To: <101442.rc510730950@nixpkgs.nixlore.dev>
References: <101442@nixpkgs.nixlore.dev> <101442.rc510730950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101442#discussion_r510731509
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>      lzip
>      pkgconfig
>      python3
> -    valgrind
> +    (stdenv.lib.optionalString (!stdenv.isDarwin) valgrind)

Yes, `doCheck` is already disabled on darwin.

Edit: seems it's a no-op anyway if it can't find `valgrind`.
