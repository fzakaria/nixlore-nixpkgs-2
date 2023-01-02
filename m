From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: document some tips in debugging stdenv bootstrap tower
Date: Mon, 02 Jan 2023 09:17:19 +0000
Message-ID: <208478.rc1059909043@nixpkgs.nixlore.dev>
In-Reply-To: <208478.rc1059879148@nixpkgs.nixlore.dev>
References: <208478@nixpkgs.nixlore.dev> <208478.rc1059879148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208478#discussion_r1059909043
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -1,8 +1,55 @@
> [...]
> +# with nixpkgs equivalents of packages.
> +#
> +# Goals of the bootstrap process:
> +# 1. final stdenv must not contain any of the bootstrap files
> +#    (the only current violation is libgcc_s.so in glibc).
> +# 2. final stdenv must not contain any binaries generated directly
> +#    by bootstrap compiler (the only currently known violation is
> +#    all of glibc).

> Good point on those static libs!

I remembered why this bothers me so much: https://github.com/NixOS/nixpkgs/pull/170215/commits/518353b4b616989dd440cae20298502f245accc9
