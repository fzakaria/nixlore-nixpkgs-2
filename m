From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tumpa: init at 0.1.1
Date: Wed, 06 Jan 2021 10:47:22 +0000
Message-ID: <108522.rc552501890@nixpkgs.nixlore.dev>
In-Reply-To: <108522.patch.e149a5c90cfe@nixpkgs.nixlore.dev>
References: <108522@nixpkgs.nixlore.dev> <108522.patch.e149a5c90cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108522#discussion_r552501890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/johnnycanencrypt/default.nix b/pkgs/development/python-modules/johnnycanencrypt/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  installCheckInputs = [
> +    pytestCheckHook
> +    numpy
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    maturin build --release --manylinux off --strip

```suggestion
    maturin build --release --manylinux off --strip --cargo-extra-args="-j $NIX_BUILD_CORES --frozen"
```
