From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.paddle_bfloat: build from source
Date: Tue, 18 Jul 2023 04:55:12 +0000
Message-ID: <243898.rc1266218817@nixpkgs.nixlore.dev>
In-Reply-To: <243898.patch.de2ba762a157@nixpkgs.nixlore.dev>
References: <243898@nixpkgs.nixlore.dev> <243898.patch.de2ba762a157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243898#discussion_r1266218817
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddle-bfloat/default.nix b/pkgs/development/python-modules/paddle-bfloat/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchPypi {
> +    pname = "paddle_bfloat";
> +    inherit version;
> +    hash = "sha256-mrjQCtLsXOvqeHHMjuMx65FvMfZ2+wTh1ao9ZJE+9xw=";
> +  };
> +
> +  postPatch = ''
> +    sed '1i#include <memory>' -i bfloat16.cc # gcc12

```suggestion
    sed '1i#include <memory>' -i bfloat16.cc # gcc12
    # replace deprecated function for python3.11
    substituteInPlace bfloat16.cc \
      --replace "Py_TYPE(&NPyBfloat16_Descr) = &PyArrayDescr_Type" "Py_SET_TYPE(&NPyBfloat16_Descr, &PyArrayDescr_Type)"
```
I don't know how upstream makes binaries for python 3.11, but without this patch, the build fails.
This function is implemented in python 3.9 and later.

https://docs.python.org/3.11/whatsnew/3.11.html#whatsnew311-c-api-porting
