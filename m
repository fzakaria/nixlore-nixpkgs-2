From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Thu, 28 Oct 2021 10:22:21 +0000
Message-ID: <143060.rc738250350@nixpkgs.nixlore.dev>
In-Reply-To: <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev> <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#discussion_r738250350
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = ./binfmt-p-wrapper.c;
> +
> +  dontUnpack = true;
> +  dontInstall = true;
> +
> +  buildPhase = ''
> +    $CC -static -o $out -DTARGET_QEMU=\"${emulator}\" ${debugFlag} $src

```suggestion
    runHook preBuild
    $CC -o $out -static -std=c99 -O2 \
       -DTARGET_QEMU=\"${emulator}\" \
       ${lib.optionalString enableDebug "-DDEBUG"} \
       $src
    runHook postBuild
```
