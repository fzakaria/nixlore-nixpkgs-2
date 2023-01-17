From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teeworlds: build on macOS
Date: Tue, 17 Jan 2023 14:22:21 +0000
Message-ID: <208826.rc1072271402@nixpkgs.nixlore.dev>
In-Reply-To: <208826.rc1072264434@nixpkgs.nixlore.dev>
References: <208826@nixpkgs.nixlore.dev> <208826.rc1072264434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208826#discussion_r1072271402
X-GitHub-Login: Luflosi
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

In the first version of this PR, I used four `mv`s in the `postPatch` phase to achieve the same thing. I then changed it to using a patch instead since @wegank suggested something similar in https://github.com/NixOS/nixpkgs/pull/208826#discussion_r1060350047. I can change it back if you would prefer this, I have no particular preference over which of the two alternatives to use.
