From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.einops: init at 0.3.2
Date: Sun, 12 Sep 2021 12:37:39 +0000
Message-ID: <137517.rc706831570@nixpkgs.nixlore.dev>
In-Reply-To: <137517.patch.46ede3924cc8@nixpkgs.nixlore.dev>
References: <137517@nixpkgs.nixlore.dev> <137517.patch.46ede3924cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137517#discussion_r706831570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/einops/default.nix b/pkgs/development/python-modules/einops/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  # No CUDA in sandbox
> +  EINOPS_SKIP_CUPY = 1;
> +
> +  checkPhase = ''
> +    export HOME=$TMPDIR
> +    python -m nose tests -vds

```suggestion
    ${python.interpreter} -m nose tests -vds
```
or can we use nosetests?
