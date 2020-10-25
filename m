From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: fix build on darwin
Date: Sun, 25 Oct 2020 03:21:09 +0000
Message-ID: <101526.rc511540984@nixpkgs.nixlore.dev>
In-Reply-To: <101526.patch.ea1c57754b09@nixpkgs.nixlore.dev>
References: <101526@nixpkgs.nixlore.dev> <101526.patch.ea1c57754b09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101526#discussion_r511540984
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bacula/default.nix b/pkgs/tools/backup/bacula/default.nix
> @@ -1,4 +1,6 @@
> -{ stdenv, fetchurl, sqlite, postgresql, zlib, acl, ncurses, openssl, readline }:
> +{ stdenv, fetchurl, sqlite, postgresql, zlib, acl, ncurses, openssl, readline
> +, darwin

We usually pass individual frameworks rather than whole `darwin` scope:
```suggestion
, CoreFoundation, IOKit
```
