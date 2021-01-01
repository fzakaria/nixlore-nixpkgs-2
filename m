From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Migrate qt515
Date: Fri, 01 Jan 2021 07:59:32 +0000
Message-ID: <106742.rc550743801@nixpkgs.nixlore.dev>
In-Reply-To: <106742.patch.16ec307c2177@nixpkgs.nixlore.dev>
References: <106742@nixpkgs.nixlore.dev> <106742.patch.16ec307c2177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106742#discussion_r550743801
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/seafile-shared/default.nix b/pkgs/misc/seafile-shared/default.nix
> @@ -1,22 +1,24 @@
> -{stdenv, fetchFromGitHub, which, autoreconfHook, pkgconfig, vala, python2, curl, libevent, glib, libsearpc, sqlite, intltool, fuse, ccnet, libuuid }:
> +{ stdenv, fetchFromGitHub, which, autoreconfHook, pkgconfig

If this is already edited, how about:

1. Use `pkg-config` (not the deprecated alias `pkgconfig`)
2. Split them each line to:

```
{ stdenv
, fetchFromGitHub
, which
...
}:
