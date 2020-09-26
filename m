From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-remote-codecommit: init at 1.15.1
Date: Sat, 26 Sep 2020 19:29:12 +0000
Message-ID: <98847.rc495487686@nixpkgs.nixlore.dev>
In-Reply-To: <98847@nixpkgs.nixlore.dev>
References: <98847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98847#discussion_r495487686
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-remote-codecommit/default.nix b/pkgs/development/python-modules/git-remote-codecommit/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "052j1a4a9gccyq6wrzih81jgxx9ayqqdh42iy72zibgrji5d96fd";
> +  };
> +
> +  propagatedBuildInputs = [ botocore ];

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.

```

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```
