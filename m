From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Tue, 02 Aug 2022 23:08:13 +0000
Message-ID: <176839.rc936095568@nixpkgs.nixlore.dev>
In-Reply-To: <176839.rc936071828@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.rc936071828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r936095568
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
> @@ -38,18 +39,17 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postPatch = ''
> -    for f in indi-qsi/CMakeLists.txt \
> -             indi-dsi/CMakeLists.txt \
> -             indi-armadillo-platypus/CMakeLists.txt \
> -             indi-orion-ssg3/CMakeLists.txt
> +    for f in */CMakeLists.txt \
> +             */*.rules;

It seems they do; they are used from both packages apparently.
