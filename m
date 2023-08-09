From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.numpyro: 0.11.0 -> 0.12.1
Date: Wed, 09 Aug 2023 11:45:35 +0000
Message-ID: <246761.rc1288359068@nixpkgs.nixlore.dev>
In-Reply-To: <246761.patch.e2dc22802f4c@nixpkgs.nixlore.dev>
References: <246761@nixpkgs.nixlore.dev> <246761.patch.e2dc22802f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246761#discussion_r1288359068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/funsor/default.nix b/pkgs/development/python-modules/funsor/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +      "test/pyroapi/test_pyroapi.py"
> +    ];
> +
> +    doCheck = true;
> +
> +    # Enable tests via passthru to avoid cyclic dependency with numpyro.
> +    # passthru.tests = {
> +    #   check = funsor.overridePythonAttrs { doCheck = true; };

```suggestion
    #   funsor = self.overridePythonAttrs { doCheck = true; };
```
