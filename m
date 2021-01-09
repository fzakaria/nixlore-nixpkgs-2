From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathics: init at 1.1.1
Date: Sat, 09 Jan 2021 18:46:36 +0000
Message-ID: <107652.rc554459192@nixpkgs.nixlore.dev>
In-Reply-To: <107652.patch.cb086e1e17c9@nixpkgs.nixlore.dev>
References: <107652@nixpkgs.nixlore.dev> <107652.patch.cb086e1e17c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107652#discussion_r554459192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathics/default.nix b/pkgs/applications/science/math/mathics/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  deps = [
> +    sympy numpy pint django_3 mpmath dateutil llvmlite requests palettable setuptools wordcloud scikitimage
> +  ];
> +  pythonEnv = python.withPackages (p: deps);
> +in
> +  buildPythonApplication rec {
> +    pname = "mathics";
> +    version = "1.1.1";

```suggestion
    version = "1.1.1";
    disabled = !isPy3k;
```
