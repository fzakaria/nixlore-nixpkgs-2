From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Tue, 09 Feb 2021 00:21:47 +0000
Message-ID: <108750.rc572470838@nixpkgs.nixlore.dev>
In-Reply-To: <108750.rc572444473@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.rc572444473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r572470838
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -1,29 +1,23 @@
>  { lib, stdenv, fetchFromGitHub, fetchpatch, makeWrapper, cmake, pkg-config, wxGTK30, glib, pcre, m4, bash,
> -  xdg-utils, gvfs, zip, unzip, gzip, bzip2, gnutar, p7zip, xz, imagemagick, darwin }:
> +  xdg-utils, gvfs, zip, unzip, gzip, bzip2, gnutar, p7zip, xz, imagemagick, Cocoa?[],
> +  libuchardet, spdlog, xercesc, fmt, openssl, libssh, samba, neon, libnfs, libarchive }:

I can't change `Cocoa?[]` to `Cocoa` because it won't build on my system then. _Anonymous function called without required argument 'Cocoa'._ I guess you gotta have darwin for that to work.

I have no idea how codebase is supposed to compile against darwin. I suppose that means MacOS? I don't have a Mac to test it, so I'm locked out on this. For now the main goal for me is to make far2l runnable for regular GUI-less NixOS at least. So, speaking of darwin, probably leaving it exactly as it were before for now, or marking as broken (how specifically?) would be the best option.
