From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolreader: init at 3.2.45
Date: Fri, 21 Aug 2020 19:44:15 +0000
Message-ID: <95923.rc474905052@nixpkgs.nixlore.dev>
In-Reply-To: <95923.patch.be5c6c4425d4@nixpkgs.nixlore.dev>
References: <95923@nixpkgs.nixlore.dev> <95923.patch.be5c6c4425d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95923#discussion_r474905052
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunibreak/default.nix b/pkgs/development/libraries/libunibreak/default.nix
> @@ -1,17 +1,21 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/vimgadgets/libunibreak/${version}/${pname}-${version}.tar.gz";
> -    sha256 = "02657l426bk5d8h42b9ixxy1clc50mx4bzwg02nkdhs09wqw32wn";
> +  src = fetchFromGitHub {
> +    owner = "adah1972";
> +    repo = pname;
> +    rev = "libunibreak_4_3";
> +    sha256 = "19g3ixs1ycisfdnzd8v7j5r49h0x0hshchk9qwlz4i0mjv825plx";

to better support updates
```suggestion
  src = let
     rev_version = stdenv.lib.replaceStrings ["-"] ["_"] version;
  in fetchFromGitHub {
    owner = "adah1972";
    repo = pname;
    rev = "libunibreak_${rev_version}";
    sha256 = "19g3ixs1ycisfdnzd8v7j5r49h0x0hshchk9qwlz4i0mjv825plx";
```
