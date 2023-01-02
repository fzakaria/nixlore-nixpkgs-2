From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: unbreak on x86_64-darwin
Date: Mon, 02 Jan 2023 20:17:47 +0000
Message-ID: <208794.rc1060179927@nixpkgs.nixlore.dev>
In-Reply-To: <208794.patch.9144942aa343@nixpkgs.nixlore.dev>
References: <208794@nixpkgs.nixlore.dev> <208794.patch.9144942aa343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208794#discussion_r1060179927
X-GitHub-Login: AndersonTorres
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

Still broken on intel darwin.
