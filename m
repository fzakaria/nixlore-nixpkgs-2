From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite.skia: cleanup, switch to pname + version, add meta
Date: Sat, 24 Jul 2021 18:58:45 +0000
Message-ID: <131250.rc676033206@nixpkgs.nixlore.dev>
In-Reply-To: <131250.rc676032103@nixpkgs.nixlore.dev>
References: <131250@nixpkgs.nixlore.dev> <131250.rc676032103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131250#discussion_r676033206
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/aseprite/skia.nix b/pkgs/applications/editors/aseprite/skia.nix
> @@ -33,7 +34,7 @@ stdenv.mkDerivation {
>      mesa libX11
>    ];
>  
> -  preConfigure = with depSrcs; ''
> +  postUnpack = with depSrcs; ''

```
  postUnpack = with depSrcs;
    mkdir -p source/third_party/externals
    ln -s ${angle2} source/third_party/externals/angle2
    ln -s ${dng_sdk} source/third_party/externals/dng_sdk
    ln -s ${piex} source/third_party/externals/piex
    ln -s ${sfntly} source/third_party/externals/sfntly
  '';
