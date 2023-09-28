From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pytest-postgresql: init at 5.0.0
Date: Thu, 28 Sep 2023 11:11:37 +0000
Message-ID: <257714.rc1339956399@nixpkgs.nixlore.dev>
In-Reply-To: <257714.patch.46dfdf0c8370@nixpkgs.nixlore.dev>
References: <257714@nixpkgs.nixlore.dev> <257714.patch.46dfdf0c8370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257714#discussion_r1339956399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-postgresql/default.nix b/pkgs/development/python-modules/pytest-postgresql/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    owner = "ClearcodeHQ";
> +    repo = "pytest-postgresql";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-uWKp9yxTdlswoDPMlhx+2mF1cdhFzhGYKGHdXPGlz+w=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace "--cov" "" --replace "--max-worker-restart=0" ""

```suggestion
    substituteInPlace pyproject.toml \
      --replace "--cov" "" \
      --replace "--max-worker-restart=0" ""
```
