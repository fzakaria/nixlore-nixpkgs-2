From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: implement PEP 668
Date: Mon, 01 May 2023 15:48:33 +0000
Message-ID: <229166.rc1181671999@nixpkgs.nixlore.dev>
In-Reply-To: <229166.patch.398d374346c1@nixpkgs.nixlore.dev>
References: <229166@nixpkgs.nixlore.dev> <229166.patch.398d374346c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229166#discussion_r1181671999
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -483,6 +483,19 @@ in with passthru; stdenv.mkDerivation {
> [...]
> +    Error=To install Python packages system-wide, try 'nix-env -iA
> +     python3.pkgs.xyz', where xyz is the package you are trying to
> +     install.
> +
> +     If you wish to install a non-packaged Python package,
> +     create a virtual environment using python3 -m venv path/to/venv.
> +     Then use path/to/venv/bin/python and path/to/venv/bin/pip. Make
> +     sure you have python3-full installed.

```suggestion
     sure you have python3-full installed, note that NixOS does not expose the classical library in your global environment.
     Therefore, many packages will not work out of the box, consider using a project like nix-ld: https://github.com/Mic92/nix-ld if this feature is important for you.
```
