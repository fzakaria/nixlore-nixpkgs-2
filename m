From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkyml: init at 1.4.3
Date: Mon, 17 May 2021 16:54:06 +0000
Message-ID: <122958.rc633699686@nixpkgs.nixlore.dev>
In-Reply-To: <122958.patch.2be7ad54b45a@nixpkgs.nixlore.dev>
References: <122958@nixpkgs.nixlore.dev> <122958.patch.2be7ad54b45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122958#discussion_r633699686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkyml/default.nix b/pkgs/tools/misc/bkyml/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  # The pyscaffold is not a runtime dependency but just a python project bootstrapping tool. Thus,
> +  # instead of implement this package in nix we remove a dependency on it and fix up the version
> +  # of the package, that has been affected by the pyscaffold package dependency removal.
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "['pyscaffold>=3.0a0,<3.1a0'] + " ""
> +    substituteInPlace setup.py --replace "use_pyscaffold=True" ""

```suggestion
    substituteInPlace setup.py \
      --replace "['pyscaffold>=3.0a0,<3.1a0'] + " ""
      --replace "use_pyscaffold=True" ""
```
