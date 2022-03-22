From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgit-pink: init at 1.3.0
Date: Tue, 22 Mar 2022 15:01:33 +0000
Message-ID: <165273.rc832301102@nixpkgs.nixlore.dev>
In-Reply-To: <165273.rc832261616@nixpkgs.nixlore.dev>
References: <165273@nixpkgs.nixlore.dev> <165273.rc832261616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165273#discussion_r832301102
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/cgit/default.nix b/pkgs/applications/version-management/git-and-tools/cgit/default.nix
> @@ -1,11 +1,6 @@
> -{ lib, stdenv, fetchurl, openssl, zlib, asciidoc, libxml2, libxslt
> -, docbook_xsl, pkg-config, luajit
> -, coreutils, gnused, groff, docutils
> -, gzip, bzip2, lzip, xz, zstd
> -, python, wrapPython, pygments, markdown
> -}:
> +{ lib, fetchurl, callPackage, luajit }:

That was my problem as well (and fetchurl, although we could just pass through all the arguments).  I don't like those packages (like Rust) that have to repeat all the callPackage arguments…
