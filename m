From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymunk: init at 6.0.0
Date: Fri, 16 Jul 2021 08:59:58 +0000
Message-ID: <130329.rc671085618@nixpkgs.nixlore.dev>
In-Reply-To: <130329.patch.443a880ccba0@nixpkgs.nixlore.dev>
References: <130329@nixpkgs.nixlore.dev> <130329.patch.443a880ccba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130329#discussion_r671085618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymunk/default.nix b/pkgs/development/python-modules/pymunk/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  preBuild = ''
> +    ${python.interpreter} setup.py build_ext --inplace
> +  '';
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = ''
> +    pytest pymunk/tests/
> +  '';

```suggestion
  checkInputs = [ pytestCheckHook ];
```
You might need to add 

```
  pytestFlagsArray = [
    "pymunk/tests"
  ];
```
