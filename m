From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Fri, 20 Oct 2023 16:27:22 +0000
Message-ID: <122608.rc1367221220@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc942519134@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc942519134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1367221220
X-GitHub-Login: adrian-gierakowski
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

will do
