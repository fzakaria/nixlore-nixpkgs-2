From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vcsh to 2.x
Date: Tue, 07 Sep 2021 09:43:34 +0000
Message-ID: <136720.rc703354684@nixpkgs.nixlore.dev>
In-Reply-To: <136720.rc703324531@nixpkgs.nixlore.dev>
References: <136720@nixpkgs.nixlore.dev> <136720.rc703324531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136720#discussion_r703354684
X-GitHub-Login: alerque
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

Hmmm, unless the parts to *run* the autoconf/automake generated bits are included in `makeWrapper` and/or `pkgconfig`. The tarball ships with a `configure` file build from `configure.ac` using `make dist`, so maybe the necessary batteries are included?
