From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.qutip: init at 4.5.2
Date: Mon, 28 Dec 2020 20:31:25 +0000
Message-ID: <103412.rc549478191@nixpkgs.nixlore.dev>
In-Reply-To: <103412.patch.9e1b6539b6ea@nixpkgs.nixlore.dev>
References: <103412@nixpkgs.nixlore.dev> <103412.patch.9e1b6539b6ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103412#discussion_r549478191
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  nativeBuildInputs = [ numpy scipy cython pytest setuptoolsBuildHook ];
> +
> +  enableParallelBuilding = true;
> +
> +  buildPhase = ''
> +  ${python.interpreter} setup.py --with-openmp bdist_wheel
> +  '';

```suggestion
  setupPyGlobalFlags = "--with-openmp";
```
