From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Wed, 10 Aug 2022 14:24:42 +0000
Message-ID: <122608.rc942519134@nixpkgs.nixlore.dev>
In-Reply-To: <122608.patch.6cecfd8ad723@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.patch.6cecfd8ad723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r942519134
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -835,179 +835,161 @@ rec {
> [...]
> -            nativeBuildInputs = [ jq ];
> -          } ''
> -          ${if (tag == null) then ''
> -            outName="$(basename "$out")"
> -            outHash=$(echo "$outName" | cut -d - -f 1)
> +    let
> +      baseImageLayersCount = if fromImage == null then 0 else
> +      import (

This is an import from derivation, which isn't necessary. Could you move the layer count related logic back into the builder(s)?
