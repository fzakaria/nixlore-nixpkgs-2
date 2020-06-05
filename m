From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jsonrpc{client,server}: init at {3.3.6,4.1.3}
Date: Fri, 05 Jun 2020 22:04:43 +0000
Message-ID: <89549.rc436185416@nixpkgs.nixlore.dev>
In-Reply-To: <89549.patch.a597a8a51532@nixpkgs.nixlore.dev>
References: <89549@nixpkgs.nixlore.dev> <89549.patch.a597a8a51532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89549#discussion_r436185416
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonrpcserver/default.nix b/pkgs/development/python-modules/jsonrpcserver/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "649680c293facb6ae7c3f5c8028e4623c55195db5216847e9f25f85cba2d443a";
> +  };
> +
> +  propagatedBuildInputs = [ apply_defaults jsonschema ];
> +

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.

```

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```
