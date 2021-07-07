From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theharvester: 3.2.3 -> 4.0.0
Date: Wed, 07 Jul 2021 01:03:58 +0000
Message-ID: <129474.rc664967869@nixpkgs.nixlore.dev>
In-Reply-To: <129474.patch.20e4bb677dd6@nixpkgs.nixlore.dev>
References: <129474@nixpkgs.nixlore.dev> <129474.patch.20e4bb677dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129474#discussion_r664967869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/theharvester/default.nix b/pkgs/tools/security/theharvester/default.nix
> @@ -33,14 +33,23 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  ];
>  
> -  checkPhase = "runHook preCheck ; pytest tests/test_myparser.py ; runHook postCheck";
>    # We don't run other tests (discovery modules) because they require network access
> +  checkPhase = ''
> +  runHook preCheck
> +  pytest tests/test_myparser.py
> +  runHook postCheck

```suggestion
    runHook preCheck
    pytest tests/test_myparser.py
    runHook postCheck
```
