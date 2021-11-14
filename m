From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spectral-cube: upgrade and fix build
Date: Sun, 14 Nov 2021 12:47:10 +0000
Message-ID: <145774.rc748849723@nixpkgs.nixlore.dev>
In-Reply-To: <145774.patch.690131976e9a@nixpkgs.nixlore.dev>
References: <145774@nixpkgs.nixlore.dev> <145774.patch.690131976e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145774#discussion_r748849723
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/casa-formats-io/default.nix b/pkgs/development/python-modules/casa-formats-io/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  # Tests require a large (800 Mb) dataset, so we merely check that
> +  # the module is imported correctly.
> +  pythonImportsCheck = [ "casa_formats_io" ];
> +
> +  meta = {
> +    description = "Dask-based reader for CASA data";
> +    homepage = "http://radio-astro-tools.github.io";
> +    license = lib.licenses.lgpl2;

License seems to be `LGPLv2`.

```suggestion
    license = lib.licenses.lgpl2Only;
```
