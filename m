From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Wed, 30 Mar 2022 19:27:36 +0000
Message-ID: <166334.rc838892942@nixpkgs.nixlore.dev>
In-Reply-To: <166334.patch.cae8d1a2ed7e@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev> <166334.patch.cae8d1a2ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#discussion_r838892942
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -1,6 +1,7 @@
>  { fetchurl, lib, stdenv, buildPackages
>  , curl, openssl, zlib, expat, perlPackages, python3, gettext, cpio
>  , gnugrep, gnused, gawk, coreutils # needed at runtime by git-filter-branch etc
> +, withSshSupport ? true

`withSshSupport` is misleading. SSH is supported either way, this is just about using a fixed SSH binary by hard-coding the Nix store path.
