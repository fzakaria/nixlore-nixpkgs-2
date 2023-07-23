From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Sun, 23 Jul 2023 23:05:44 +0000
Message-ID: <243071.rc1271574224@nixpkgs.nixlore.dev>
In-Reply-To: <243071.rc1264414960@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev> <243071.rc1264414960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#discussion_r1271574224
X-GitHub-Login: SuperSandro2000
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

Can't we just list the relevant files here?
