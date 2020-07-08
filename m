From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bloop: 1.3.4 -> 1.4.3
Date: Wed, 08 Jul 2020 07:07:19 +0000
Message-ID: <91758.rc451327337@nixpkgs.nixlore.dev>
In-Reply-To: <91758.patch.a6715ae510b3@nixpkgs.nixlore.dev>
References: <91758@nixpkgs.nixlore.dev> <91758.patch.a6715ae510b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91758#discussion_r451327337
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
> @@ -1,72 +1,77 @@
> [...]
> -  version = "1.3.4";
> -  nailgunCommit = "d7ed5db"; # Fetched from https://github.com/scalacenter/bloop/releases/download/v${version}/install.py
> -
> -  client = stdenv.mkDerivation {
> -    name = "${baseName}-client-${version}";
> +{ stdenv, fetchurl, coursier,
> + autoPatchelfHook, 
> + lib, zlib }:

```suggestion
{ stdenv
, fetchurl
, coursier
, autoPatchelfHook
, lib
, zlib 
}:
```

I personally think this looks/works best
