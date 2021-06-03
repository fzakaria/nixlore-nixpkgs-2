From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 03 Jun 2021 19:26:54 +0000
Message-ID: <125350.rc645069423@nixpkgs.nixlore.dev>
In-Reply-To: <125350.rc644550843@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.rc644550843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r645069423
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "typedb";
> +  version = typedbVersion;
> +
> +  src = srcFolder;
> +
> +  phases = [ "installPhase" "installCheckPhase" ];

Exactly. `tar` is part of stdenv, so its unpackPhase behavior is also in `stdenv`

https://github.com/NixOS/nixpkgs/blob/5cc08e40f699674505e80f9add379b1bb9133da3/pkgs/stdenv/generic/setup.sh#L813

`nativeBuildInputs = [ unzip ];` would cause the following setup hook to run

https://github.com/NixOS/nixpkgs/blob/bd1630ed0a688bd02129d3a9e687f5ac89dc9d49/pkgs/tools/archivers/unzip/setup-hook.sh#L1

but you don't need that because the fetcher already unpacks it beforehand.

In fact, `fetchzip` is implemented with `unpackFile`, backed by the same hook mechanism, so it supports tarballs too. Most packages use `fetchurl` though.
