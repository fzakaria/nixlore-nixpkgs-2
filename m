From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: unbreak on x86_64-darwin
Date: Mon, 02 Jan 2023 22:55:08 +0000
Message-ID: <208794.rc1060205795@nixpkgs.nixlore.dev>
In-Reply-To: <208794.rc1060179927@nixpkgs.nixlore.dev>
References: <208794@nixpkgs.nixlore.dev> <208794.rc1060179927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208794#discussion_r1060205795
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
> @@ -106,7 +110,8 @@ stdenv.mkDerivation rec {
>      license = licenses.lgpl21Only;
>      maintainers = with maintainers; [ joachifm AndersonTorres ];
>      platforms = platforms.unix;
> -    broken = stdenv.isDarwin;
> +    # https://www.mail-archive.com/tinycc-devel@nongnu.org/msg10199.html
> +    broken = stdenv.isDarwin && stdenv.isAarch64;

Fixed.
