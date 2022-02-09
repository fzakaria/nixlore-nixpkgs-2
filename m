From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snakemake: init at 6.15.2
Date: Wed, 09 Feb 2022 03:27:30 +0000
Message-ID: <158709.rc802240069@nixpkgs.nixlore.dev>
In-Reply-To: <158709.patch.4c47762bf7d3@nixpkgs.nixlore.dev>
References: <158709@nixpkgs.nixlore.dev> <158709.patch.4c47762bf7d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158709#discussion_r802240069
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snakemake/default.nix b/pkgs/development/python-modules/snakemake/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    pandas
> +    pytest
> +    requests-mock
> +  ];
> +
> +  checkPhase = ''
> +    py.test --ignore tests/test_tes.py --ignore tests/test_tibanna.py
> +  '';

```suggestion
  checkInputs = [
    pandas
    pytestCheckHook
    requests-mock
  ];

  disabledTestPaths = [
    "tests/test_tes.py"
    "tests/test_tibanna.py"
  ];
```
