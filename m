From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Tue, 13 Jun 2023 11:14:53 +0000
Message-ID: <237151.rc1227953985@nixpkgs.nixlore.dev>
In-Reply-To: <237151.rc1225949359@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.rc1225949359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1227953985
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +, lib, makeWrapper, perl, stdenv, texinfo, unzip, which }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "djgpp";
> +  version = "12.1.0";
> +  buildVersion = if i686Build then "${version}-i686" else "${version}";
> +
> +  # adapted from https://github.com/andrewwutw/build-djgpp/blob/master/script/12.1.0

Ah, they are not "shell vars"? You are using them merely as `#define`s (to borrow a C preprocessor keyword)?

Usually we write those constants in lowercase.

This is a bit more complicated. For now, forget the `env` then.
