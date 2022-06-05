From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn2: hack to avoid referencing bootstrap tools
Date: Sun, 05 Jun 2022 07:02:10 +0000
Message-ID: <175785.rc889657896@nixpkgs.nixlore.dev>
In-Reply-To: <175785.rc888764275@nixpkgs.nixlore.dev>
References: <175785@nixpkgs.nixlore.dev> <175785.rc888764275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175785#discussion_r889657896
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libidn2/hack.nix b/pkgs/development/libraries/libidn2/hack.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, lib, libidn2, libunistring, runCommandLocal, patchelf }:
> +# Construct a copy of libidn2.* where all (transitive) libc references (in .bin)
> +# get replaced by a new one, so that there's no reference to bootstrap tools.
> +runCommandLocal
> +  "${libidn2.pname}-${libidn2.version}"
> +  {
> +    outputs = [ "bin" "dev" "out" ];
> +    buildInputs = [ patchelf ];

Right, dropped.  I think I sometime got burnt by this on darwin, but this hack is linux-only. (glibc-stdenv, but that's the same set as linux in our case).
