From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: use pytestCheckHook & disable failing tests
Date: Wed, 30 Aug 2023 11:52:41 +0000
Message-ID: <251923.rc1310150608@nixpkgs.nixlore.dev>
In-Reply-To: <251923.patch.cdde96e75835@nixpkgs.nixlore.dev>
References: <251923@nixpkgs.nixlore.dev> <251923.patch.cdde96e75835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251923#discussion_r1310150608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -101,19 +101,45 @@ in buildPythonPackage rec {
> [...]
>    checkPhase = ''
>      runHook preCheck
>      pushd "$out"
> -    ${python.interpreter} -c 'import numpy, sys; sys.exit(numpy.test("fast", verbose=10) is False)'
> +    pytestCheckPhase
>      popd
>      runHook postCheck
>    '';

```suggestion
  preCheck = ''
    cd "$out"
  '';
```
