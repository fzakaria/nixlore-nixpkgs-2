From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing: default to latest if it is newer
Date: Thu, 29 Jul 2021 17:04:16 +0000
Message-ID: <130872.rc679333370@nixpkgs.nixlore.dev>
In-Reply-To: <130872.r718333110@nixpkgs.nixlore.dev>
References: <130872@nixpkgs.nixlore.dev> <130872.r718333110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130872#discussion_r679333370
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21290,7 +21295,10 @@ in
>    # - Update the rev in ../os-specific/linux/kernel/linux-libre.nix to the latest one.
>  
>    # Intentionally lacks recurseIntoAttrs, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
> -  linuxPackages_testing = linuxPackagesFor pkgs.linux_testing;
> +  linuxPackages_testing =
> +    if linux_latest.kernelAtLeast linux_testing.version
> +    then recurseIntoAttrs (linuxPackagesFor linux_testing)
> +    else linuxPackagesFor linux_testing;

Just leave it like it was, we don't need to test _latest again.
