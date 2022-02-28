From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pep257: rename to pydocstyle, python3Packages.pytest-pep257: abandoned by upstream
Date: Mon, 28 Feb 2022 18:45:45 +0000
Message-ID: <162222.rc816158740@nixpkgs.nixlore.dev>
In-Reply-To: <162222@nixpkgs.nixlore.dev>
References: <162222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162222#discussion_r816158740
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pep257/default.nix b/pkgs/development/python-modules/pytest-pep257/default.nix
> @@ -1,20 +1,39 @@
> [...]
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "082v3d5k4331x53za51kl8zxsndsw1pcyf1xdfpb2gjdjrhixb8w";
> +    sha256 = "082v3d1k4331x51za51kl8zxsndsw1pcyf1xdfpb2gjdjrhixb8w";

looks like this should be reverted:
```
error: hash mismatch in fixed-output derivation '/nix/store/zbrk5jy0jaaqm9sf4mak6v9ks6jvhx35-pytest-pep257-0.0.5.tar.gz.drv':
         specified: sha256-HK0eYZZNPrGuaz04z27gulndP6IzFPVD6WEMMkMbWyA=
            got:    sha256-HK0eYZZNPrGuaz04z27gulndP6IzFPVH6WEMMksbWyA=
