From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.6 -> 2.4.7
Date: Sun, 21 Aug 2022 03:12:20 +0000
Message-ID: <167071.rc950779819@nixpkgs.nixlore.dev>
In-Reply-To: <167071.rc950668333@nixpkgs.nixlore.dev>
References: <167071@nixpkgs.nixlore.dev> <167071.rc950668333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167071#discussion_r950779819
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
> @@ -34,10 +34,18 @@ stdenv.mkDerivation rec {
> [...]
> +  '' +
> +  # libtool commit da2e352735722917bf0786284411262195a6a3f6 changed
> +  # the shebang from `/bin/sh` (which is a special sandbox exception)
> +  # to `/usr/bin/env sh`, meaning that we now need to patch shebangs
> +  # in libtoolize and ltmain.sh since `dontPatchShebangs` is set:
> +  ''
> +    substituteInPlace libtoolize.in       --replace '#! /usr/bin/env sh' '#!${runtimeShell}'
> +    substituteInPlace build-aux/ltmain.in --replace '#! /usr/bin/env sh' '#!${runtimeShell}'

I think the fix is

https://github.com/amjoseph-nixpkgs/nixpkgs/commit/b5aad8addf1d4a84dbf7545965584bd19fb7e42e

Testing now...
