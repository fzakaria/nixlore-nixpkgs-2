From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Mon, 22 May 2023 16:08:37 +0000
Message-ID: <225904.rc1200730547@nixpkgs.nixlore.dev>
In-Reply-To: <225904.rc1164800347@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.rc1164800347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1200730547
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xtensor-python/default.nix b/pkgs/development/python-modules/xtensor-python/default.nix
> @@ -10,26 +10,36 @@
> [...]
>      repo = pname;
>      rev = version;
> -    sha256 = "17la76hn4r1jv67dzz8x2pzl608r0mnvz854407mchlzj6rhsxza";
> +    sha256 = "sha256-kLFt5Ah5/ZO6wfTZQviVXeIAVok+/F/XCwpgPSagOMo=";
>    };
>  
>    nativeBuildInputs = [ cmake pybind11 ];
> +  checkInputs = [ gtest ]; # find_package fails if we use nativeCheckInputs

This behavior is because `checkInputs` are added to `buildInputs` and `nativeCheckInputs` are added to `nativeBuildInputs`.
Since `gtest` is linked in the buildPhase, it needs to be included in buildInputs.
