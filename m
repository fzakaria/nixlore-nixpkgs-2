From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: set proper PYTHONPATH for addons
Date: Wed, 21 Jul 2021 13:37:16 +0000
Message-ID: <130887.rc673979475@nixpkgs.nixlore.dev>
In-Reply-To: <130887.rc673977644@nixpkgs.nixlore.dev>
References: <130887@nixpkgs.nixlore.dev> <130887.rc673977644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130887#discussion_r673979475
X-GitHub-Login: aanderse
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

Yes.

```
nix-repl> kodi.pythonPackages.makePythonPath (with kodi.pythonPackages; [ pillow pycryptodome ])
"/nix/store/6cfajs6lsy9b4wxp3jvyyl1g5x2pjmpr-python3-3.8.9/lib/python3.8/site-packages:/nix/store/fs9hp5yszpykjqr172p0020m3nfraikv-python3.8-Pillow-8.2.0/lib/python3.8/site-packages:/nix/store/0sysxwcbmlknjy0938jrj33vszrg10vq-python3.8-pycryptodome-3.10.1/lib/python3.8/site-packages:/nix/store/vbka8fvf5jspiszlc7b6cwnw3k1w53gw-python3.8-olefile-0.46/lib/python3.8/site-packages"
```
