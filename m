From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teeworlds: build on macOS
Date: Tue, 17 Jan 2023 21:16:15 +0000
Message-ID: <208826.rc1072829734@nixpkgs.nixlore.dev>
In-Reply-To: <208826.rc1072264434@nixpkgs.nixlore.dev>
References: <208826@nixpkgs.nixlore.dev> <208826.rc1072264434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208826#discussion_r1072829734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
> @@ -15,26 +17,52 @@ stdenv.mkDerivation rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # Can't use fetchpatch or fetchpatch2 because of https://github.com/NixOS/nixpkgs/issues/32084
> +    # Using fetchurl instead is also not a good idea, see https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-727223713
> +    ./rename-VERSION-to-VERSION.txt.patch

Na, leave it as is.
