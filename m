From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: enable tests; lift to top level
Date: Sun, 10 Jan 2021 14:04:41 +0000
Message-ID: <104401.rc554572261@nixpkgs.nixlore.dev>
In-Reply-To: <104401.patch.47ae218d9e88@nixpkgs.nixlore.dev>
References: <104401@nixpkgs.nixlore.dev> <104401.patch.47ae218d9e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104401#discussion_r554572261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
> @@ -1,24 +1,43 @@
> [...]
> +    markdown
> +  ];
>  
> -  # There are no tests on pypi
> -  doCheck = false;
> +  # Import paths differ by a "build/lib" subdirectory, but the files are
> +  # the same, so we ignore import mismatches.
> +  checkPhase = "PY_IGNORE_IMPORTMISMATCH=1 pytest";

```suggestion
  precheck = ''
    export PY_IGNORE_IMPORTMISMATCH=1
  '';
```
