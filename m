From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.e1000e: 3.3.5.3 -> 3.8.4
Date: Mon, 06 Jul 2020 10:22:39 +0000
Message-ID: <91444.rc450127479@nixpkgs.nixlore.dev>
In-Reply-To: <91444.patch.587bb6eace2c@nixpkgs.nixlore.dev>
References: <91444@nixpkgs.nixlore.dev> <91444.patch.587bb6eace2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91444#discussion_r450127479
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/e1000e/default.nix b/pkgs/os-specific/linux/e1000e/default.nix
> @@ -4,19 +4,19 @@ assert stdenv.lib.versionOlder kernel.version "4.10";
> [...]
>  
>    hardeningDisable = [ "pic" ];
>  
>    configurePhase = ''
>      cd src
>      kernel_version=${kernel.modDirVersion}
> -    sed -i -e 's|/lib/modules|${kernel.dev}/lib/modules|' Makefile
> +    sed -i -e 's|/lib/modules|${kernel.dev}/lib/modules|' Makefile common.mk

`/lib/modules` is now only used in `Makefile` for the `rpm` and `uninstall` targets. So, only `common.mk` needs to be updated. Also, for single file substitutions `substituteInPlace` is preferred, so it would be best to replace this `sed` command by:

```
    substituteInPlace common.mk \
      --replace "/lib/modules" "${kernel.dev}/lib/modules"
```
