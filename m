From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Wed, 15 Mar 2023 10:15:35 +0000
Message-ID: <221229.rc1136823115@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1136774865@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1136774865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1136823115
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35300,8 +35300,8 @@ with pkgs;
>  
>    angband = callPackage ../games/angband { };
>  
> -  anki = python39Packages.callPackage ../games/anki {
> -    inherit (darwin.apple_sdk.frameworks) CoreAudio;
> +  anki = callPackage ../games/anki {
> +    # inherit (darwin.apple_sdk.frameworks) CoreAudio;

The use of `callPackage` is for two reasons:

1. The nixpkgs docs encourage it, i.e. here: https://github.com/NixOS/nixpkgs/blob/c39b1ec7c07feb5fd9fad0bacbe8f4b74b23ab06/doc/languages-frameworks/python.section.md?plain=1#L1158-L1160
2. Doing it naively results in `protobuf`, at the top, being the python protobuf package instead of the top-level `pkgs.protobuf`, so it seemed easier to follow the guide in that regard too

----

python39 is because upstream is bundling 3.9, not 3.10 or some other python: https://github.com/ankitects/anki/blob/76d8807315fcc2675e7fa44d9ddf3d4608efc487/build/ninja_gen/src/python.rs#L21-L26

My experience has been that python minor versions like 3.9 vs 3.10 often have enough differences that it's worth sticking to a known-to-work version.
