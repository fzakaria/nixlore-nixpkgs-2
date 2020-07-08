From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bloop: 1.3.4 -> 1.4.3
Date: Wed, 08 Jul 2020 07:08:23 +0000
Message-ID: <91758.rc451327822@nixpkgs.nixlore.dev>
In-Reply-To: <91758.patch.a6715ae510b3@nixpkgs.nixlore.dev>
References: <91758@nixpkgs.nixlore.dev> <91758.patch.a6715ae510b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91758#discussion_r451327822
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
> @@ -1,72 +1,77 @@
> [...]
> +{ stdenv, fetchurl, coursier,
> + autoPatchelfHook, 
> + lib, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  basename = "bloop";
> +  version = "1.4.3";
> +  name = "bloop-${version}";

```suggestion
  pname = "bloop";
  version = "1.4.3";
```

`stdenv.mkDerivation` will concatenate these to make name on a derivation level (not on an attribute level, however)
