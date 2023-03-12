From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji: fixup, patch for newer glob
Date: Sun, 12 Mar 2023 07:48:50 +0000
Message-ID: <220752.rc1133203469@nixpkgs.nixlore.dev>
In-Reply-To: <220752.patch.8dcc17b6c1de@nixpkgs.nixlore.dev>
References: <220752@nixpkgs.nixlore.dev> <220752.patch.8dcc17b6c1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220752#discussion_r1133203469
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -66,6 +66,10 @@ in stdenv.mkDerivation rec {
>    buildPhase = ''
>      runHook preBuild
>  
> +    # this is API change in glob >9
> +    substituteInPlace helpers/generate-font-glyphs.js \
> +      --replace "require('glob').sync" "require('glob').globSync"

I think this should be put in `postPatch`. Otherwise LGTM.
