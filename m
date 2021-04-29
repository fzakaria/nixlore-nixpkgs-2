From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest-helpers-namespace: add missing dependency
Date: Thu, 29 Apr 2021 23:28:09 +0000
Message-ID: <121122.rc623486760@nixpkgs.nixlore.dev>
In-Reply-To: <121122.patch.309dc32405bf@nixpkgs.nixlore.dev>
References: <121122@nixpkgs.nixlore.dev> <121122.patch.309dc32405bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121122#discussion_r623486760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    export HOME=$TMPDIR
> +  '';
> +
> +  checkInputs = [ passlib pytestCheckHook twine webtest ];
> +
> +  # These tests try to use the network
> +  disabledTests =
> +    [ "test_pipInstall_openOk" "test_pipInstall_authedOk" "test_hash_algos" ];

```suggestion
  disabledTests = [
    "test_pipInstall_openOk"
    "test_pipInstall_authedOk"
    "test_hash_algos"
  ];
```

Why does test_hash_algos fail?
