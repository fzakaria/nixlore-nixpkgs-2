From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugtrain: init at v0.4.1
Date: Mon, 12 Oct 2020 16:48:39 +0000
Message-ID: <100333.rc503416897@nixpkgs.nixlore.dev>
In-Reply-To: <100333.patch.9de5bf446a55@nixpkgs.nixlore.dev>
References: <100333@nixpkgs.nixlore.dev> <100333.patch.9de5bf446a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100333#discussion_r503416897
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ugtrain/default.nix b/pkgs/tools/misc/ugtrain/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, autoconf, automake, binutils, glib, libtool, pkg-config, scanmem, fetchFromGitHub }:

`glib` not used. Also, it's somewhat common to use lines to separate arguments, and putting the "native" deps first:

```suggestion
{ stdenv
, fetchFromGitHub
, autoreconfHook
, pkg-config
, scanmem
}:
```
