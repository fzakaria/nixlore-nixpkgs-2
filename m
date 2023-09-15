From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-ninja: init at 0.22.2
Date: Fri, 15 Sep 2023 01:14:54 +0000
Message-ID: <255088.rc1326672365@nixpkgs.nixlore.dev>
In-Reply-To: <255088.patch.e3a6b0c4eb15@nixpkgs.nixlore.dev>
References: <255088@nixpkgs.nixlore.dev> <255088.patch.e3a6b0c4eb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255088#discussion_r1326672365
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ninja/default.nix b/pkgs/development/python-modules/django-ninja/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, pytest-django
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "django-ninja";
> +  version = "0.22.2";
> +  format = "pyproject";

```suggestion
  format = "pyproject";
  
  disabled = pythonOlder "3.7";
```
Could you please add `disabled`?
https://github.com/vitalik/django-ninja/blob/7f5def3aeacf5500334604f028b22314a7e42eae/pyproject.toml#L50
