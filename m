From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Wed, 04 Jan 2023 21:09:51 +0000
Message-ID: <208939.rc1061885353@nixpkgs.nixlore.dev>
In-Reply-To: <208939.patch.c764d7ab2ce0@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev> <208939.patch.c764d7ab2ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#discussion_r1061885353
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentsne/default.nix b/pkgs/development/python-modules/opentsne/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    cython
> +    numpy
> +    scikit-learn
> +    scipy
> +  ];
> +
> +  # No such file or directory: 'data/macosko_2015.pkl.gz'
> +  doCheck = false;

```
  checkInputs = [ pytestCheckHook ];
  preCheck = let
    macosko2015 = fetchurl {
      url = "https://file.biolab.si/opentsne/benchmark/macosko_2015.pkl.gz";
      hash = "sha256-WFhQwfdmtaNRR1olTj6EWlWceajoL/12WA+t1HzDrvA=";
    };
  in ''
    mkdir -p data
    ln -s ${macosko2015} data/macosko_2015.pkl.gz

    # ensure tests find installed package, not source dir
    mv openTSNE openTSNE.hidden
  '';
  disabledTests = lib.optionals (!stdenv.hostPlatform.isx86_64) [
    # overly precise comparison against reference
    # presumably calculated on x86
    "test_iris"
  ];
```

Obviously you'll need to provide `fetchurl`, `stdenv` and `pytestCheckHook` via the args.

(found file via https://github.com/pavlin-policar/openTSNE/issues/212)
