From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] s3fs: fix dependencies
Date: Thu, 31 Dec 2020 17:19:46 +0000
Message-ID: <108059.rc550574568@nixpkgs.nixlore.dev>
In-Reply-To: <108059.patch.7dbc223af4fa@nixpkgs.nixlore.dev>
References: <108059@nixpkgs.nixlore.dev> <108059.patch.7dbc223af4fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108059#discussion_r550574568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  preConfigure = ''
> +    substituteInPlace setup.py --replace 'botocore>=1.17.44,<1.17.45' 'botocore'
> +  '';
> +
> +  propagatedBuildInputs = [ wrapt aiohttp aioitertools botocore ];
> +
> +  # tests not distributed on pypi
> +  doCheck = false;

```suggestion
  doCheck = false;
  
  pythonImportsCheck = [ "aiobotocore" ];
```
