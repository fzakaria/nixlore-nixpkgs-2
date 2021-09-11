From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sat, 11 Sep 2021 10:40:38 +0000
Message-ID: <136489.rc706596498@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r706596498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
> @@ -186,138 +187,141 @@ in {
> [...]
> +        # This is broken for cross-compilation because the package
> +        # set will be shifted back by nativeBuildInputs.
> +
> +        "--set NIM_CONFIG_PATH ${placeholder "out"}/etc/nim"
> +        # Use the custom configuration
> +
> +        ''--set NIX_HARDENING_ENABLE "''${NIX_HARDENING_ENABLE/fortify}"''
> +        # Fortify hardening appends -O2 to gcc flags which is unwanted for unoptimized nim builds.

```suggestion
        # Used by nim-gdb
        "--prefix PATH : ${lib.makeBinPath [ buildPackages.gdb ]}:${placeholder "out"}/bin"

        # These libraries may be referred to by the standard library.
        # This is broken for cross-compilation because the package
        # set will be shifted back by nativeBuildInputs.
        "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ openssl pcre ]}"

        # Use the custom configuration
        "--set NIM_CONFIG_PATH ${placeholder "out"}/etc/nim"

        # Fortify hardening appends -O2 to gcc flags which is unwanted for unoptimized nim builds.
        ''--set NIX_HARDENING_ENABLE "''${NIX_HARDENING_ENABLE/fortify}"''
```
gdb should probably be specific to that package
