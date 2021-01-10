From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: build Arc from source
Date: Sun, 10 Jan 2021 19:42:10 +0000
Message-ID: <108274.rc554613213@nixpkgs.nixlore.dev>
In-Reply-To: <108274.rc554597070@nixpkgs.nixlore.dev>
References: <108274@nixpkgs.nixlore.dev> <108274.rc554597070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108274#discussion_r554613213
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -25,12 +33,35 @@ let
> [...]
> +  unpackPhase = ''
> +    cp -r ${Mindustry} Mindustry
> +    cp -r ${Arc} Arc
> +    chmod -R u+w -- Mindustry Arc
> +    cp ${stb.src}/stb_image.h Arc/arc-core/csrc/
> +    cp -r ${soloud} Arc/arc-core/csrc/soloud
> +    chmod -R u+w -- Arc
> +    sourceRoot=Mindustry

Changed to have the sourceRoot at top level.
