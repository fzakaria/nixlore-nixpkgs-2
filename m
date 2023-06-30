From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Fri, 30 Jun 2023 13:10:26 +0000
Message-ID: <240183.rc1247847237@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.646d7c14cfd7@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.646d7c14cfd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1247847237
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msprime/default.nix b/pkgs/development/python-modules/msprime/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    demes
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-xdist
> +  ];
> +

```suggestion
  checkPhase = ''
    runHook preCheck
    
    # avoid adding the current directory to sys.path
    # https://docs.pytest.org/en/7.1.x/explanation/pythonpath.html#invoking-pytest-versus-python-m-pytest
    pytest -xvs --import-mode append \
      --ignore=tests/test_demography.py \
      ...
      
    runHook postCheck
  '';
```
