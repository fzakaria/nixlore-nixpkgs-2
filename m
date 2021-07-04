From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigcopier: init at 1.0.0
Date: Sun, 04 Jul 2021 01:18:15 +0000
Message-ID: <128921.rc663429841@nixpkgs.nixlore.dev>
In-Reply-To: <128921.patch.1188245f1001@nixpkgs.nixlore.dev>
References: <128921@nixpkgs.nixlore.dev> <128921.patch.1188245f1001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128921#discussion_r663429841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apksigcopier/default.nix b/pkgs/development/tools/apksigcopier/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles pandoc ];
> +  propagatedBuildInputs = with python3Packages; [ click ];
> +  checkInputs = with python3Packages; [ flake8 mypy pylint ];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace /bin/bash ${bash}/bin/bash
> +    substituteInPlace Makefile --replace 'apksigcopier --version' 'python3 apksigcopier --version'

```suggestion
    substituteInPlace Makefile \
      --replace /bin/bash ${bash}/bin/bash \
      --replace 'apksigcopier --version' '${python.interpreter} apksigcopier --version'
```
