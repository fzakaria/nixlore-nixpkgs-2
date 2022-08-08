From: "bezmuth" <bezmuth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dino: add tests
Date: Mon, 08 Aug 2022 08:34:17 +0000
Message-ID: <185173.rc939973082@nixpkgs.nixlore.dev>
In-Reply-To: <185173.rc939580763@nixpkgs.nixlore.dev>
References: <185173@nixpkgs.nixlore.dev> <185173.rc939580763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185173#discussion_r939973082
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -73,6 +73,26 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  cmakeFlags = ["-DBUILD_TESTS=yes"];
> +
> +  doCheck = true;
> +  checkPhase = ''
> +  echo "================= Running built tests ================="
> +  set -x

Should I use "set -e" here instead then? I based this script on the zlib example in the nixpkgs docs because I'm not super familiar with bash scripting.
