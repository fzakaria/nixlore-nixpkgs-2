From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgit-pink: init at 1.3.0
Date: Tue, 22 Mar 2022 14:30:56 +0000
Message-ID: <165273.rc832261616@nixpkgs.nixlore.dev>
In-Reply-To: <165273.patch.deab83e11674@nixpkgs.nixlore.dev>
References: <165273@nixpkgs.nixlore.dev> <165273.patch.deab83e11674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165273#discussion_r832261616
X-GitHub-Login: sternenseemann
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

A problem of this approach is that we loose overrideability of all arguments of `common.nix`. Ideally we just `import` `common.nix` in these files, so the `callPackage` in `all-packages.nix` will see the arguments of `common.nix`, not the ones in `default.nix` / `pink.nix`.

This should be easy to do, I'm just not sure how to best inject the extra `luajit` dependency.
