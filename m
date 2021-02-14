From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libnacl: 1.7.1 -> 1.7.2
Date: Sun, 14 Feb 2021 02:42:29 +0000
Message-ID: <113050.rc575743025@nixpkgs.nixlore.dev>
In-Reply-To: <113050.rc575731050@nixpkgs.nixlore.dev>
References: <113050@nixpkgs.nixlore.dev> <113050.rc575731050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113050#discussion_r575743025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libnacl/default.nix b/pkgs/development/python-modules/libnacl/default.nix
> @@ -1,33 +1,39 @@
> [...]
>  
>    postPatch =
> -    let soext = stdenv.hostPlatform.extensions.sharedLibrary; in ''
> -    substituteInPlace "./libnacl/__init__.py" --replace "ctypes.cdll.LoadLibrary('libsodium${soext}')" "ctypes.cdll.LoadLibrary('${libsodium}/lib/libsodium${soext}')"
> -  '';
> +    let soext = stdenv.hostPlatform.extensions.sharedLibrary; in
> +    ''
> +      substituteInPlace "./libnacl/__init__.py" --replace "ctypes.cdll.LoadLibrary('libsodium${soext}')" "ctypes.cdll.LoadLibrary('${libsodium}/lib/libsodium${soext}')"

```suggestion
      substituteInPlace "./libnacl/__init__.py" \
        --replace "ctypes.cdll.LoadLibrary('libsodium${soext}')" \ 
        "ctypes.cdll.LoadLibrary('${libsodium}/lib/libsodium${soext}')"
```
