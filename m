From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.invocations: init at 2.6.0
Date: Sun, 27 Mar 2022 10:59:08 +0000
Message-ID: <165911.rc835889011@nixpkgs.nixlore.dev>
In-Reply-To: <165911.patch.82761fb68837@nixpkgs.nixlore.dev>
References: <165911@nixpkgs.nixlore.dev> <165911.patch.82761fb68837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165911#discussion_r835889011
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/releases/default.nix b/pkgs/development/python-modules/releases/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "semantic_version<2.7" "semantic_version"
> +  '';
> +
> +  propagatedBuildInputs = [ semantic-version sphinx ];
> +
> +  # No tests...

The repos contains a folder [tests](https://github.com/bitprophet/releases/tree/master/tests). IT doesn't seem to be a test suite in the classical sense.

```suggestion
  # No tests
  doCheck = false;

  pythonImportsCheck = [
    "releases"
  ];
```
