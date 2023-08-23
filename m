From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pkg-about: init at 1.0.8
Date: Wed, 23 Aug 2023 14:24:26 +0000
Message-ID: <249527.rc1303103619@nixpkgs.nixlore.dev>
In-Reply-To: <249527.patch.b0e96863dc12@nixpkgs.nixlore.dev>
References: <249527@nixpkgs.nixlore.dev> <249527.patch.b0e96863dc12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249527#discussion_r1303103619
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pkg-about/default.nix b/pkgs/development/python-modules/pkg-about/default.nix
> @@ -36,6 +36,19 @@ buildPythonPackage rec {
> [...]
> +  # The test suite is empty, but adding the check here in case tests get added in the future
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    python -m tests.__main__.py
> +
> +    runHook postCheck
> +  '';

Using `doCheck` allows to skip the non-existing tests.

```suggestion
  # Module has no tests
  doCheck = false;
```
