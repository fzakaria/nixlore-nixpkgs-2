From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepwave: 0.0.11 -> 0.0.12
Date: Sun, 24 Jul 2022 21:29:21 +0000
Message-ID: <182024.rc928314634@nixpkgs.nixlore.dev>
In-Reply-To: <182024.patch.10d88dbcfec8@nixpkgs.nixlore.dev>
References: <182024@nixpkgs.nixlore.dev> <182024.patch.10d88dbcfec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182024#discussion_r928314634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepwave/default.nix b/pkgs/development/python-modules/deepwave/default.nix
> @@ -10,37 +10,46 @@
> [...]
>    # unable to find ninja although it is available, most likely because it looks for its pip version
>    postPatch = ''
>      substituteInPlace setup.cfg --replace "ninja" ""
> +
> +    # Adding ninja to the path forcibly
> +    mv src/deepwave/__init__.py tmp
> +    echo "${linePatch}" > src/deepwave/__init__.py
> +    cat tmp >> src/deepwave/__init__.py

```suggestion
    mv src/deepwave/__init__.py tmp
    echo "${linePatch}" > src/deepwave/__init__.py
    cat tmp >> src/deepwave/__init__.py
    rm tmp
```
