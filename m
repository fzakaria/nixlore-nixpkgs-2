From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pydiscourse: init at 1.4.0
Date: Tue, 29 Aug 2023 17:53:23 +0000
Message-ID: <252145.rc1309172207@nixpkgs.nixlore.dev>
In-Reply-To: <252145.patch.42b7ffe5611a@nixpkgs.nixlore.dev>
References: <252145@nixpkgs.nixlore.dev> <252145.patch.42b7ffe5611a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252145#discussion_r1309172207
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydiscourse/default.nix b/pkgs/development/python-modules/pydiscourse/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "pydiscourse";
> +  version = "1.4.0";
> +  format = "setuptools";
> +
> +  # the tox.ini file sets the tests up for Python 3.[7-10] only
> +  patches = [ ./0001-Enable-the-tests-for-Python-3.11.patch ];

The patch is not needed. It looks like that the tests are not sensitive to the Python release. `unittestCheckHook` will help here.

```suggestion
  nativeCheckInputs = [
    unittestCheckHook
  ];
```
