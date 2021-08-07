From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 07 Aug 2021 09:56:39 +0000
Message-ID: <119719.rc684612901@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc682612445@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc682612445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r684612901
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, lib, fetchFromGitHub, pkg-config, python3Packages, autoreconfHook
> +, libuuid, sqlite, glib, libevent, libsearpc, openssl, fuse, libarchive, which
> +, vala, cmake, oniguruma }:
> +
> +let
> +  libevhtp = import ./libevhtp.nix {
> +    inherit stdenv lib fetchFromGitHub cmake libevent;
> +  };

You mean declared as a public nix package? Because seafile-server relies on a non-upstream fork for libevhtp containing specific patches.
This fork is out of sync with upstream so we don't want any other package to rely on this specific libevhtp package.
