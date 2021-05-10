From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.anbox: 2019-11-15 -> 2020-06-14, mark broken for kernels not supported
Date: Mon, 10 May 2021 22:55:00 +0000
Message-ID: <122410.rc629733915@nixpkgs.nixlore.dev>
In-Reply-To: <122410.patch.71adc0124b9e@nixpkgs.nixlore.dev>
References: <122410@nixpkgs.nixlore.dev> <122410.patch.71adc0124b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122410#discussion_r629733915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/anbox/kmod.nix b/pkgs/os-specific/linux/anbox/kmod.nix
> @@ -34,10 +34,9 @@ stdenv.mkDerivation {
>    meta = with lib; {
>      description = "Anbox ashmem and binder drivers.";
>      homepage = "https://github.com/anbox/anbox-modules";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Only;
>      platforms = platforms.linux;
> -    broken = (versionOlder kernel.version "4.4");
> +    broken = kernel.kernelOlder "4.4" || !kernel.kernelOlder "5.5";

```suggestion
    broken = kernel.kernelOlder "4.4" || kernel.kernelAtLeast "5.5";
```
