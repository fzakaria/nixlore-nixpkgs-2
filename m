From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyzbar: init at 0.1.9
Date: Wed, 23 Mar 2022 03:17:19 +0000
Message-ID: <164944.rc832810470@nixpkgs.nixlore.dev>
In-Reply-To: <164944.patch.e56a280abda6@nixpkgs.nixlore.dev>
References: <164944@nixpkgs.nixlore.dev> <164944.patch.e56a280abda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164944#discussion_r832810470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzbar/default.nix b/pkgs/development/python-modules/pyzbar/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  propagatedBuildInputs = [ zbar pillow numpy ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  # find_library doesn't return an absolute path
> +  # https://github.com/NixOS/nixpkgs/issues/7307
> +  postPatch = ''
> +    substituteInPlace pyzbar/zbar_library.py --replace "find_library('zbar')" "'${zbar.lib}/lib/libzbar.so.0'"

```suggestion
    substituteInPlace pyzbar/zbar_library.py \
      --replace "find_library('zbar')" "'${lib.getLib zbar}/lib/libzbar.so.0'"
```
This will also not work on darwin.
