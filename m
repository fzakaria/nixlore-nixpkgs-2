From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liberation_ttf_v1: fix build after #248865
Date: Mon, 14 Aug 2023 07:57:29 +0000
Message-ID: <249059.rc1293101264@nixpkgs.nixlore.dev>
In-Reply-To: <249059.rc1293096627@nixpkgs.nixlore.dev>
References: <249059@nixpkgs.nixlore.dev> <249059.rc1293096627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249059#discussion_r1293101264
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/liberation-fonts/default.nix b/pkgs/data/fonts/liberation-fonts/default.nix
> @@ -20,7 +20,10 @@ let
>          installPhase = ''
>            find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} \;
>  
> -          install -m444 -Dt $out/share/doc/${pname}-${version} ${lib.concatStringsSep " " docsToInstall}
> +          for i in ${toString docsToInstall}; do

I'm not sure how that will work with installing multiple files, I think this way it's at least clear what we're trying to do.
