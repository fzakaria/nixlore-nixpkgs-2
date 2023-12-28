From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-djvulibre: init at 0.9.0
Date: Thu, 28 Dec 2023 04:41:54 +0000
Message-ID: <220465.rc1437372188@nixpkgs.nixlore.dev>
In-Reply-To: <220465.patch.eac0d1a0a4e8@nixpkgs.nixlore.dev>
References: <220465@nixpkgs.nixlore.dev> <220465.patch.eac0d1a0a4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220465#discussion_r1437372188
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-djvulibre/default.nix b/pkgs/development/python-modules/python-djvulibre/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, pkg-config
> +, unittestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-djvulibre";
> +  version = "0.9.0";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
Could you please `pyproject = true` instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters

Then `setuptools` and `wheel` should be added to `nativeBuildInputs`.
https://github.com/FriedrichFroebel/python-djvulibre/blob/0609966fad04b7661488d59638f85862ef8a2708/pyproject.toml#L3
