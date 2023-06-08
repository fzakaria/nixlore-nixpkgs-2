From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-leaflet: init at 0.29.0
Date: Thu, 08 Jun 2023 06:39:06 +0000
Message-ID: <236107.rc1222524103@nixpkgs.nixlore.dev>
In-Reply-To: <236107.patch.7d5ddf8b1d12@nixpkgs.nixlore.dev>
References: <236107@nixpkgs.nixlore.dev> <236107.patch.7d5ddf8b1d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236107#discussion_r1222524103
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-leaflet/default.nix b/pkgs/development/python-modules/django-leaflet/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, pythonOlder
> +, fetchPypi
> +, python3Packages
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "django-leaflet";
> +  version = "0.29.0";

Upstream has limited their support for the [Python releases](https://github.com/makinacorpus/django-leaflet/blob/0.29.0/CHANGES#LL9C1-L9C50).

```suggestion
  version = "0.29.0";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```
