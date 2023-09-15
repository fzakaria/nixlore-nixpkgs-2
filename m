From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: fix cross-compilation
Date: Fri, 15 Sep 2023 06:47:16 +0000
Message-ID: <255212.rc1326870405@nixpkgs.nixlore.dev>
In-Reply-To: <255212.patch.b6c05bc36720@nixpkgs.nixlore.dev>
References: <255212@nixpkgs.nixlore.dev> <255212.patch.b6c05bc36720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255212#discussion_r1326870405
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spdlog/default.nix b/pkgs/development/libraries/spdlog/default.nix
> @@ -34,12 +34,18 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ fmt ];
>    checkInputs = [ catch2_3 ];
>  
> +  # Don't build tests if not needed
> +  preConfigure = ''

This logic can be converted to Nix, which I'd prefer.
