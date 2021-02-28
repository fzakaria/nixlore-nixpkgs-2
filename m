From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-magic: 0.4.18 -> 0.4.20
Date: Sun, 28 Feb 2021 11:41:00 +0000
Message-ID: <112786.rc584282565@nixpkgs.nixlore.dev>
In-Reply-To: <112786.patch.e040a832ac36@nixpkgs.nixlore.dev>
References: <112786@nixpkgs.nixlore.dev> <112786.patch.e040a832ac36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112786#discussion_r584282565
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-magic/default.nix b/pkgs/development/python-modules/python-magic/default.nix
> @@ -1,28 +1,43 @@
> [...]
> +
>    postPatch = ''
> -    substituteInPlace magic.py --replace "ctypes.util.find_library('magic')" "'${file}/lib/libmagic${stdenv.hostPlatform.extensions.sharedLibrary}'"
> +    substituteInPlace magic/__init__.py --replace "ctypes.util.find_library('magic')" "'${file}/lib/libmagic${stdenv.hostPlatform.extensions.sharedLibrary}'"
>    '';
>  
> -  doCheck = false;
> +  checkInputs = [ pytestCheckHook glibcLocales ];

```suggestion
  checkInputs = [ glibcLocales ];
```
Upstream tests don't depend on pytest.
