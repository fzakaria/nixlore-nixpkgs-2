From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: set proper PYTHONPATH for addons
Date: Wed, 21 Jul 2021 13:35:03 +0000
Message-ID: <130887.rc673977644@nixpkgs.nixlore.dev>
In-Reply-To: <130887.patch.acf6abcafcf0@nixpkgs.nixlore.dev>
References: <130887@nixpkgs.nixlore.dev> <130887.patch.acf6abcafcf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130887#discussion_r673977644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/wrapper.nix b/pkgs/applications/video/kodi/wrapper.nix
> @@ -1,8 +1,19 @@
> [...]
> +{ lib, makeWrapper, buildEnv, kodi, addons, callPackage }:
>  
>  let
> +  kodiPackages = callPackage ../../../top-level/kodi-packages.nix { inherit kodi; };
> +
>    # linux distros are supposed to provide pillow and pycryptodome
> -  requiredPythonPackages = with kodi.pythonPackages; [ pillow pycryptodome] ++ addons;
> +  requiredPythonPath = kodi.pythonPackages.makePythonPath (with kodi.pythonPackages; [ pillow pycryptodome ]);

```suggestion
  requiredPythonPath = with kodi.pythonPackages; makePythonPath ([ pillow pycryptodome ]);
```
Does that work?
