From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 09 Nov 2021 16:23:40 +0000
Message-ID: <144253.rc745787388@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.938a9e00c5b2@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.938a9e00c5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r745787388
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cppe/default.nix b/pkgs/development/python-modules/cppe/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildPythonPackage rec {
> +  inherit (cppe) pname version src meta;
> +
> +  # The python interface requires eigen3, but builds from a checkout in tree.
> +  # Using the nixpkgs version instead.
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace '"external/eigen3",' '"${eigen}/include/eigen3",'

```suggestion
      --replace 'external/eigen3' '${eigen}/include/eigen3'
```
remove maybe-unnecessary quotes (didn't check the setup.py to see if this actually works)
