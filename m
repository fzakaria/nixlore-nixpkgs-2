From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing: default to latest if it is newer
Date: Wed, 21 Jul 2021 08:17:39 +0000
Message-ID: <130872.rc673760281@nixpkgs.nixlore.dev>
In-Reply-To: <130872.rc673576450@nixpkgs.nixlore.dev>
References: <130872@nixpkgs.nixlore.dev> <130872.rc673576450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130872#discussion_r673760281
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21268,7 +21268,10 @@ in
>    # - Update the rev in ../os-specific/linux/kernel/linux-libre.nix to the latest one.
>  
>    # Intentionally lacks recurseIntoAttrs, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
> -  linuxPackages_testing = linuxPackagesFor pkgs.linux_testing;
> +  linuxPackages_testing =
> +    if lib.versionAtLeast linux_latest.version pkgs.linux_testing.version
> +    then linuxPackages_latest
> +    else linuxPackagesFor pkgs.linux_testing;

@Atemu Nice suggestion, didn't know about that function! But I think it should be `linux_latest.kernelAtLeast` or the arguments need to be flipped.
```
nix-repl> if linux_latest.kernelAtLeast linux_testing.version then linux_latest.version else linux_testing.version
"5.13.3"

nix-repl> if linux_latest.kernelOlder linux_testing.version then linux_latest.version else linux_testing.version
"5.13-rc6"
```
