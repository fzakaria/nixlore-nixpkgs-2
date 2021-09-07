From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vcsh to 2.x
Date: Tue, 07 Sep 2021 10:05:42 +0000
Message-ID: <136720.rc703370945@nixpkgs.nixlore.dev>
In-Reply-To: <136720.rc703324531@nixpkgs.nixlore.dev>
References: <136720@nixpkgs.nixlore.dev> <136720.rc703324531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136720#discussion_r703370945
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/vcsh/default.nix b/pkgs/applications/version-management/vcsh/default.nix
> @@ -1,26 +1,42 @@
> -{ lib, stdenv, fetchFromGitHub, which, git, ronn, perlPackages }:
> +{ lib, stdenv
> +, fetchurl
> +, makeWrapper
> +, pkg-config
> +, autoconf
> +, automake

Yes. What I mean by "`autoconf` and `automake` not needed" is that the _build_ doesn't need them, because the `./configure` script included in the release tarball is complete.
