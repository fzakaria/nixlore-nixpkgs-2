From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pysimdjson: 5.0.2
Date: Mon, 13 Mar 2023 10:07:49 +0000
Message-ID: <212882.rc1133698454@nixpkgs.nixlore.dev>
In-Reply-To: <212882.patch.a9bac44f96e9@nixpkgs.nixlore.dev>
References: <212882@nixpkgs.nixlore.dev> <212882.patch.a9bac44f96e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212882#discussion_r1133698454
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysimdjson/default.nix b/pkgs/development/python-modules/pysimdjson/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  stdenv,
> +  python3Packages,
> +  fetchFromGitHub,
> +  simdjson,
> +}:
> +python3Packages.buildPythonPackage rec {
> +  pname = "pysimdjson";
> +  version = "5.0.2";

```suggestion
  version = "5.0.2";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```

Upstream says [`>=3.5`](https://github.com/TkTech/pysimdjson/blob/master/setup.py#L94). For a new package I suggest to stick to supported Python releases as there is a high change that nobody will test it on Python 3.5.
