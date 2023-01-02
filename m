From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: document some tips in debugging stdenv bootstrap tower
Date: Mon, 02 Jan 2023 08:09:02 +0000
Message-ID: <208478.rc1059879148@nixpkgs.nixlore.dev>
In-Reply-To: <208478.patch.062e14b5617f@nixpkgs.nixlore.dev>
References: <208478@nixpkgs.nixlore.dev> <208478.patch.062e14b5617f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208478#discussion_r1059879148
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

```suggestion
# 2. final stdenv must not contain any of the bootstrap files
#    (the only current violations are: libgcc_s.so in glibc,
#    the lib{mpfr,mpc,gmp,isl} which are statically linked
#    into the final gcc).
```

See `bootstrap-stage3`, where the bootstrap compiler is used to compile `.a` versions of those four libraries.  **This drives me nuts, by the way.**  I don't know why, but it bothers me a lot.  The code has been there since cfde88976ba4cddd01b1bb28b40afd12ea93a11d.

`nix-tree --derivation $(nix-instantiate -A gcc)` is helpful for untangling all of this.
