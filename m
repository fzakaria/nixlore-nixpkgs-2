From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Thu, 13 Apr 2023 08:45:21 +0000
Message-ID: <225904.rc1165207136@nixpkgs.nixlore.dev>
In-Reply-To: <225904.rc1164800347@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.rc1164800347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1165207136
X-GitHub-Login: SuperSandro2000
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

> Should I just drop them from the checkPhase then?

I think we rather won't tests that don't work cross than no tests.



> Is there any chance that there are some search path-building hooks that account for `checkInputs` but not for `nativeCheckInputs`?

Could certainly be the case but I don't have any concreate ideas.
