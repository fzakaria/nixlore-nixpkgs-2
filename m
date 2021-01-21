From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.jupyterlab: 2.2.9 -> 3.0.11
Date: Thu, 21 Jan 2021 20:46:12 +0000
Message-ID: <107869.rc562186111@nixpkgs.nixlore.dev>
In-Reply-To: <107869.patch.d9728515e637@nixpkgs.nixlore.dev>
References: <107869@nixpkgs.nixlore.dev> <107869.patch.d9728515e637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107869#discussion_r562186111
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter_server/default.nix b/pkgs/development/python-modules/jupyter_server/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "01992bz0j36ibb859fshznbk7njxy7dab0krvdra8asr32brbki3";
> +  };
> +
> +  postPatch = ''

use `substituteInPlace` instead. Example bellow

```shell
      substituteInPlace dolfin/jit/jit.py \
        --replace 'pkgconfig.exists("dolfin")' 'pkgconfig.exists("${dolfin}/lib/pkgconfig/dolfin.pc")' \
        --replace 'pkgconfig.parse("dolfin")' 'pkgconfig.parse("${dolfin}/lib/pkgconfig/dolfin.pc")'
```
