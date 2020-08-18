From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.toPythonModule: also support `overridePythonAttrs`.
Date: Tue, 18 Aug 2020 06:15:20 +0000
Message-ID: <95687.rc471937642@nixpkgs.nixlore.dev>
In-Reply-To: <95687.rc471769946@nixpkgs.nixlore.dev>
References: <95687@nixpkgs.nixlore.dev> <95687.rc471769946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95687#discussion_r471937642
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -81,7 +81,9 @@ let
>          pythonPath = [ ]; # Deprecated, for compatibility.
>          requiredPythonModules = requiredPythonModules drv.propagatedBuildInputs;
>        };
> -    });
> +    }) // {
> +      overridePythonAttrs = drv.overrideAttrs;
> +    };

I see. Any suggestion how this can be resolved by adding the override option after the original function (`stdenv.mkDerivation`) has already been called? This here also seems a case where https://github.com/NixOS/rfcs/pull/3 would be helpful.
