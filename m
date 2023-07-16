From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Sun, 16 Jul 2023 18:00:02 +0000
Message-ID: <243071.rc1264722204@nixpkgs.nixlore.dev>
In-Reply-To: <243071.rc1264414960@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev> <243071.rc1264414960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#discussion_r1264722204
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
> @@ -28,27 +32,32 @@ stdenv.mkDerivation rec {
> [...]
> +
>    postPatch = ''
> -    for f in indi-qsi/CMakeLists.txt \
> -             indi-dsi/CMakeLists.txt \
> -             indi-armadillo-platypus/CMakeLists.txt \
> -             indi-orion-ssg3/CMakeLists.txt
> -    do
> +    for f in $(find . -name "CMakeLists.txt"); do

Yeah I know :grimacing:  I thought the sledgehammer approach was suitable here as I completely lost track about which cmake files contained references to udev and which not so I wanted to stop bothering. I could also use patch files in the patchPhase. Not sure which the best approach would be.
