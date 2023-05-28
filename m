From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tftpy: init 0.8.2
Date: Sun, 28 May 2023 12:57:04 +0000
Message-ID: <234534.rc1208543481@nixpkgs.nixlore.dev>
In-Reply-To: <234534.patch.29504a335420@nixpkgs.nixlore.dev>
References: <234534@nixpkgs.nixlore.dev> <234534.patch.29504a335420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234534#discussion_r1208543481
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tftpy/default.nix b/pkgs/development/python-modules/tftpy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-4dGmgO/YjroXazURdYRCUwZzkqmw+LgViOP/K557u1s=";
> +  };
> +
> +  propagatedBuildInputs = [ setuptools ];

```suggestion
  nativeBuildInputs = [ setuptools ];
```
`setuptools` is not required for propagation.
