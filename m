From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: init at 31.0.0p1
Date: Mon, 31 May 2021 21:59:42 +0000
Message-ID: <124992.rc642688134@nixpkgs.nixlore.dev>
In-Reply-To: <124992.rc642148843@nixpkgs.nixlore.dev>
References: <124992@nixpkgs.nixlore.dev> <124992.rc642148843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124992#discussion_r642688134
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, protobuf, zlib, gtest, brotli, lz4, zstd, libusb1, pcre2
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "android-tools";
> +  version = "31.0.0p1";
> +
> +  src = fetchurl {

> there is 13-14 repos

Yeah, that's a bit much.

> I don't agree tarballs are opaque as you can reproduce them. 

The problem with that is that the reproduction is not transparent and in this case probably not even reproducible at a different point in time.  
You don't know anything about how CPack was made nor which version of the sources it fetched.    
Google's repo doesn't have a single "revision" or an equivalent; it's an aggregation of whatever happens to be at the top of a few hundred repos at a certain point in time.      
It'd only become transparent if the generation was declared in Nix because then you'd have to lock the exact revision and hash of every included repo.

As I said though, too many repos. I was hoping for, like, 5 which would've been a feasible amount to maintain ourselves.

> Is it legally OK if we mirror some of Google's repositories

The APL2 allows you to redistribute source code in any way you like but, why?
