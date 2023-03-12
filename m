From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Mar 2023 23:36:16 +0000
Message-ID: <209870.rc1133342885@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.5f57c2e0f97a@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.5f57c2e0f97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1133342885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/checksum.nix b/pkgs/development/compilers/gcc/common/checksum.nix
> @@ -0,0 +1,39 @@
> [...]
> +  # `$checksum/inputs/` -- this is extremely helpful for debugging since
> +  # it's hard to get Nix to not delete the $NIX_BUILD_TOP of a successful
> +  # build.
> +  #
> +  postInstallSaveChecksumPhase = ''
> +    mv gcc/build/genchecksum gcc/build/.genchecksum-wrapped
> +    cat > gcc/build/genchecksum <<\EOF
> +    #!/bin/sh

```suggestion
    #!${runtimeShell}
```
