From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dill: 0.3.5.1 -> 0.3.6
Date: Tue, 01 Nov 2022 07:26:18 +0000
Message-ID: <198883.rc1010160802@nixpkgs.nixlore.dev>
In-Reply-To: <198883.patch.bba03d39a96f@nixpkgs.nixlore.dev>
References: <198883@nixpkgs.nixlore.dev> <198883.patch.bba03d39a96f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198883#discussion_r1010160802
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dill/default.nix b/pkgs/development/python-modules/dill/default.nix
> @@ -1,48 +1,35 @@
> [...]
> -    "test_importable"
> -    "test_method_decorator"
> -    "test_the_rest"
> -    # test exception catching needs updating, can probably be removed with next update
> -    "test_recursive_function"
> -  ];
> +  checkPhase = ''
> +    python dill/tests/__main__.py

```suggestion
    ${python.interpreter} dill/tests/__main__.py
```

ALso, we should use the hooks.

```nix
  checkPhase = ''
    runHook preCheck
    ${python.interpreter} dill/tests/__main__.py
    runHook postCheck
  '';
```
