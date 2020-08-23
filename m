From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] write_stylus: refactor (sha256)
Date: Sun, 23 Aug 2020 09:05:13 +0000
Message-ID: <96029.rc475193758@nixpkgs.nixlore.dev>
In-Reply-To: <96029.patch.4bca06b003c1@nixpkgs.nixlore.dev>
References: <96029@nixpkgs.nixlore.dev> <96029.patch.4bca06b003c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96029#discussion_r475193758
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
> @@ -23,7 +23,7 @@ mkDerivation rec {
>  
>    src = fetchurl {
>      url = "http://www.styluslabs.com/write/write${version}.tar.gz";
> -    sha256 = "1kg4qqxgg7iyxl13hkbl3j27dykra56dj67hbv0392mwdcgavihq";
> +    sha256 = "0h1wf3af7jzp3f3l8mlnshi83d7a4v4y8nfqfai4lmskyicqlz7c";

We should be suspicious when a hash for an existing tarball just changes. The upstream archive could be compromised after all. However, looking at the [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=write_stylus), it seems that upstream has new revisions within a version. It is also possible to fetch a specific revision.

Could you change the derivation to fetch a specific revision (e.g. by including the revision in the version), so that we do not get hash mismatches in the future?
