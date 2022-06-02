From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.f90nml: init at 1.4.1
Date: Thu, 02 Jun 2022 20:50:02 +0000
Message-ID: <164272.rc888402186@nixpkgs.nixlore.dev>
In-Reply-To: <164272.patch.5a17895aea13@nixpkgs.nixlore.dev>
References: <164272@nixpkgs.nixlore.dev> <164272.patch.5a17895aea13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164272#discussion_r888402186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/f90nml/default.nix b/pkgs/development/python-modules/f90nml/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v" + version;
> +    sha256 = "sha256-nSpVBAS2VvXIQwYK/qVVzEc13bicAQ+ScXpO4Rn2O+8=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  doCheck = true;

```suggestion
```
that is the default which we don't need to repeat.
I was more thinking we need something like pytest. Right now it looks like we are not executing any tests.
We should probably do something like:

```suggestion
  checkPhase = ''
    ${python.interpreter} setup.py test
  '';

```
