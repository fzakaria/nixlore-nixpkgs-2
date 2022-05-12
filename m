From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-lightning: add missing torchmetrics dependency
Date: Thu, 12 May 2022 22:25:27 +0000
Message-ID: <172300.rc871854823@nixpkgs.nixlore.dev>
In-Reply-To: <172300.patch.291a12d9a77c@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev> <172300.patch.291a12d9a77c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300#discussion_r871854823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  propagatedBuildInputs = [
> +    packaging
> +    py-deprecate
> +  ];
> +
> +  # Let the user bring their own instance
> +  buildInputs = [
> +    pytorch

```suggestion
    pytorch
    pytorch-lightning
```
``` 
==================================== ERRORS ====================================
_______________ ERROR collecting integrations/test_lightning.py ________________
ImportError while importing test module '/build/source/integrations/test_lightning.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/rl63y9f2bys4zd558dlkrj7ycj1x4w62-python3-3.10.4/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
integrations/test_lightning.py:17: in <module>
    from pytorch_lightning import LightningModule, Trainer
E   ModuleNotFoundError: No module named 'pytorch_lightning'
=============================== warnings summary ===============================
../../nix/store/m5fqlz71k3hkr192xipr007fc1gz464q-python3.10-pytest-7.1.1/lib/python3.10/site-packages/_pytest/config/__init__.py:1198
  /nix/store/m5fqlz71k3hkr192xipr007fc1gz464q-python3.10-pytest-7.1.1/lib/python3.10/site-packages/_pytest/config/__init__.py:1198: PytestRemovedIn8Warning: The --strict option is deprecated, use --strict-markers instead.
    self.issue_config_time_warning(

```
