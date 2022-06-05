From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: Add support for butteraugli and vmaf tunes
Date: Sun, 05 Jun 2022 04:24:58 +0000
Message-ID: <159461.rc889646717@nixpkgs.nixlore.dev>
In-Reply-To: <159461.patch.397724176b47@nixpkgs.nixlore.dev>
References: <159461@nixpkgs.nixlore.dev> <159461.patch.397724176b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159461#discussion_r889646717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaom/default.nix b/pkgs/development/libraries/libaom/default.nix
> @@ -16,6 +19,13 @@ stdenv.mkDerivation rec {
>      yasm perl cmake pkg-config python3
>    ];
>  
> +  buildInputs = lib.optionals enableButteraugli [
> +    # libavif -> libaom -> libjxl -> graphviz -> gd -> libavif
> +    # graphviz is only used for generating docs so it's fine to remove when building libaom
> +    (libjxl.override { graphviz = null; })

overriding packages to null is a very big anti pattern and when done wrong can cause all sorts of issues. Also this should be done in a higher level do make sure we don't mix two variants.
I would suggest to add a flag to libjxl to not build the doc instead.
