From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcfun: init at 2.1.1
Date: Fri, 18 Jun 2021 18:11:00 +0000
Message-ID: <127378.rc654605271@nixpkgs.nixlore.dev>
In-Reply-To: <127378.patch.ec92453a3487@nixpkgs.nixlore.dev>
References: <127378@nixpkgs.nixlore.dev> <127378.patch.ec92453a3487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127378#discussion_r654605271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/xcfun/default.nix b/pkgs/development/libraries/science/chemistry/xcfun/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "2.1.1";
> +
> +  nativeBuildInputs = [
> +    cmake
> +    gfortran
> +  ];
> +
> +  propagatedBuildInputs = [ python ];

```suggestion
  propagatedBuildInputs = [ (python3.withPackages (p: with p; [ pybind11 ])) ];
```
