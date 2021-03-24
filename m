From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.awkward0: 0.15.2 -> 0.15.5
Date: Wed, 24 Mar 2021 12:52:21 +0000
Message-ID: <117397.rc600448030@nixpkgs.nixlore.dev>
In-Reply-To: <117397.patch.cd58805c68be@nixpkgs.nixlore.dev>
References: <117397@nixpkgs.nixlore.dev> <117397.patch.cd58805c68be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117397#discussion_r600448030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awkward0/default.nix b/pkgs/development/python-modules/awkward0/default.nix
> @@ -2,33 +2,29 @@
> [...]
>  
> -  checkPhase = ''
> -    # Almost all tests in this file fail
> -    rm tests/test_persist.py
> -    py.test
> -  '';
> +  # Can't find a fixture
> +  disabledTests = [ "test_import_pandas" ];

```suggestion
  disabledTests = [ "test_import_pandas" ];
  
  pythonImportsCheck = [ "awkward0" ];
```
