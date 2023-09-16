From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 17:19:17 +0000
Message-ID: <253711.rc1327987488@nixpkgs.nixlore.dev>
In-Reply-To: <253711.patch.7e7f626d2823@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.patch.7e7f626d2823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1327987488
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratarmountcore/default.nix b/pkgs/development/python-modules/ratarmountcore/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeCheckInputs = [ pytest zstandard zstd ];
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    pytest --ignore=tests/test_AutoMountLayer.py --ignore=tests/test_SQLiteIndexedTar.py tests
> +
> +    runHook postCheck
> +  '';

```suggestion
  nativeCheckInputs = [ pytestCheckHook zstandard zstd ];
  disabledTestPaths = [
    "tests/test_AutoMountLayer.py"
    "tests/test_SQLiteIndexedTar.py"
  ];
```
