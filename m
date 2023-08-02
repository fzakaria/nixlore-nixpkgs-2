From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Wed, 02 Aug 2023 13:55:12 +0000
Message-ID: <245509.rc1281944446@nixpkgs.nixlore.dev>
In-Reply-To: <245509.patch.c14741f737d6@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.patch.c14741f737d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1281944446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bootstrap/installer/default.nix b/pkgs/development/python-modules/bootstrap/installer/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    PYTHONPATH=src ${python.interpreter} -m installer \
> +        --destdir "$out" --prefix "" dist/installer-*.whl

```suggestion
      --destdir "$out" --prefix "" dist/installer-*.whl
```
