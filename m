From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: fix invalid gentoo/distfiles urls
Date: Thu, 28 Sep 2023 14:28:41 +0000
Message-ID: <257808.rc1340245032@nixpkgs.nixlore.dev>
In-Reply-To: <257808.rc1340137312@nixpkgs.nixlore.dev>
References: <257808@nixpkgs.nixlore.dev> <257808.rc1340137312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257808#discussion_r1340245032
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
>    version = "2.10";
>  
>    src = fetchurl {
> -    url = "mirror://gentoo/distfiles/${pname}-${version}.tar.xz";
> +    url = "mirror://gentoo/distfiles/e8/${pname}-${version}.tar.xz";

We can simply `fetchgit` from `https://anongit.gentoo.org/git/proj/pax-utils.git` if no archive is provided and if the amount of rebuilds is not huge.
