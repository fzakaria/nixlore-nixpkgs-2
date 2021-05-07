From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphite-web: fix build
Date: Fri, 07 May 2021 08:49:19 +0000
Message-ID: <121921.rc628039720@nixpkgs.nixlore.dev>
In-Reply-To: <121921.patch.955cf497adbc@nixpkgs.nixlore.dev>
References: <121921@nixpkgs.nixlore.dev> <121921.patch.955cf497adbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121921#discussion_r628039720
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
> @@ -28,6 +28,12 @@ buildPythonPackage rec {
>      ./update-django-tagging.patch
>    ];
> 
> +  postPatch = ''
> +    # https://github.com/graphite-project/graphite-web/pull/2701
> +    substituteInPlace setup.py \
> +      --replace 'scandir' 'scandir; python_version < "3.5"'

Hi,

This looks good. I just fear that when your MR lands upstream, this substitute will still match and produce a bad substitution.

Maybe something like this could prevent this:
```sh
substituteInPlace setup.py \
  --replace "'scandir'" "'scandir; python < \"3.5\"'"
```
