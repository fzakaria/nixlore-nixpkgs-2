From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python3Packages.colcon-common-extensions: init at 0.2.1
Date: Thu, 23 Dec 2021 09:12:12 +0000
Message-ID: <149113.rc774426693@nixpkgs.nixlore.dev>
In-Reply-To: <149113.patch.f2a5fcfa25db@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev> <149113.patch.f2a5fcfa25db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113#discussion_r774426693
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-cmake/default.nix b/pkgs/development/python-modules/colcon-cmake/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "colcon-cmake";
> +  version = "0.2.26";
> +  src = fetchgit {
> +    url = "https://github.com/colcon/colcon-cmake.git";
> +    rev = "refs/tags/${version}";
> +    deepClone = true;
> +    sha256 = "H8jKNTXDd3HW8FLejgUlmhW1DQXXrZ/HOcHTrhol3ms=";
> +  };

Gotten from `nix run nixpkgs#nix-prefetch-github -- --nix colcon colcon-cmake --rev 0.2.26 --no-fetch-submodules`
```suggestion
  src = fetchFromGitHub {
    owner = "colcon";
    repo = "colcon-cmake";
    rev = version;
    sha256 = "wL00sem/g4iLIuIX5nGlxUjVfkGQWAprw5iKrIVRXIg=";
  }
```
