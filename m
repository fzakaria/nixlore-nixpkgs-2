From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checksec: Fix deps
Date: Fri, 27 Oct 2023 09:27:12 +0000
Message-ID: <239085.rc1374311694@nixpkgs.nixlore.dev>
In-Reply-To: <239085.patch.031e6935f9c9@nixpkgs.nixlore.dev>
References: <239085@nixpkgs.nixlore.dev> <239085.patch.031e6935f9c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239085#discussion_r1374311694
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/checksec/default.nix b/pkgs/os-specific/linux/checksec/default.nix
> @@ -33,18 +40,25 @@ stdenv.mkDerivation rec {
> [...]
>      ''
>        mkdir -p $out/bin
>        install checksec $out/bin
> -      substituteInPlace $out/bin/checksec --replace /lib/libc.so.6 ${glibc.out}/lib/libc.so.6
> -      substituteInPlace $out/bin/checksec --replace "/usr/bin/id -" "${coreutils}/bin/id -"
> +      substituteInPlace $out/bin/checksec --replace "/bin/sed" "${gnused}/bin/sed"
> +      substituteInPlace $out/bin/checksec --replace "/usr/bin/id" "${coreutils}/bin/id"
> +      substituteInPlace $out/bin/checksec --replace "/lib/libc.so.6" "${glibc}/lib/libc.so.6"

```suggestion
      substituteInPlace $out/bin/checksec \
          --replace "/bin/sed" "${gnused}/bin/sed" \
          --replace "/usr/bin/id" "${coreutils}/bin/id" \
          --replace "/lib/libc.so.6" "${glibc}/lib/libc.so.6"
```

substituteInPlace can take multiple `--replace` flags.
