From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.11.1
Date: Sun, 05 Dec 2021 01:06:34 +0000
Message-ID: <148646.rc762496437@nixpkgs.nixlore.dev>
In-Reply-To: <148646.patch.baec7570ba9d@nixpkgs.nixlore.dev>
References: <148646@nixpkgs.nixlore.dev> <148646.patch.baec7570ba9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148646#discussion_r762496437
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/imhex/default.nix b/pkgs/tools/security/imhex/default.nix
> @@ -47,13 +46,7 @@ stdenv.mkDerivation rec {
> [...]
> -  configurePhase = ''
> -    cmake -DCMAKE_BUILD_TYPE=Release .
> -  '';
> -
> -  buildPhase = ''
> -    make -j
> -  '';
> +  cmakeFlags = ["-DCMAKE_BUILD_TYPE=Release"];

that's the default: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L107
