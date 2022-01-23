From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.tensorflow-probability: 0.8.0 -> 0.15.0
Date: Sun, 23 Jan 2022 03:02:48 +0000
Message-ID: <156027.rc790207972@nixpkgs.nixlore.dev>
In-Reply-To: <156027.patch.38aba237ad5f@nixpkgs.nixlore.dev>
References: <156027@nixpkgs.nixlore.dev> <156027.patch.38aba237ad5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027#discussion_r790207972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -98,34 +80,31 @@ in buildPythonPackage {
> [...]
> +  # https://github.com/tensorflow/probability/blob/c2a10877feb2c4c06a4dc58281e69c37a11315b9/CONTRIBUTING.md?plain=1#L69
> +  # Ideally, tests would be run using Bazel. For now, lets's do a...
>  
>    # sanity check
> -  checkPhase = ''
> -    python -c 'import tensorflow_probability'
> -  '';
> +  pythonImportsCheck = ["tensorflow_probability"];

```suggestion
  pythonImportsCheck = [ "tensorflow_probability" ];
```
