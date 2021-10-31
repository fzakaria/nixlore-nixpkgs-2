From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmusfm: use versiont tags, add compile options
Date: Sun, 31 Oct 2021 22:57:19 +0000
Message-ID: <142135.rc739888418@nixpkgs.nixlore.dev>
In-Reply-To: <142135.rc731310086@nixpkgs.nixlore.dev>
References: <142135@nixpkgs.nixlore.dev> <142135.rc731310086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142135#discussion_r739888418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cmusfm/default.nix b/pkgs/applications/audio/cmusfm/default.nix
> @@ -1,21 +1,23 @@
> -{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, curl, libnotify, gdk-pixbuf }:
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, curl, libnotify
> +, gdk-pixbuf, libnotifySupport ? true, debug ? false }:

```suggestion
, gdk-pixbuf, libnotifySupport ? stdenv.isLinux, debug ? false }:
```

Maybe is not a very strong argument but at least it should be disabled on darwin.
