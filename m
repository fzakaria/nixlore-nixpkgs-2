From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openapi-core: 0.14.2 -> 0.15.0
Date: Tue, 04 Oct 2022 13:57:55 +0000
Message-ID: <194236.rc986903228@nixpkgs.nixlore.dev>
In-Reply-To: <194236.patch.67da50157b69@nixpkgs.nixlore.dev>
References: <194236@nixpkgs.nixlore.dev> <194236.patch.67da50157b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194236#discussion_r986903228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-core/default.nix b/pkgs/development/python-modules/openapi-core/default.nix
> @@ -1,85 +1,80 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "p1c2u";
>      repo = "openapi-core";
>      rev = version;
> -    hash = "sha256-+VyNPSq7S1Oz4eGf+jaeRTx0lZ8pUA+G+KZ/5PyK+to=";
> +    hash = "sha256-7RjKll+z9wrax9hLS4cKpQLOvmlD+lXbk9CkZi0oSbw=";
>    };

```suggestion

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace "--cov=openapi_core" "" \
      --replace "--cov-report=term-missing" "" \
      --replace "--cov-report=xml" ""
  '';

```
This is not "fixing an error" but removing arguments for pytest plugins we purposely do not want to add.
