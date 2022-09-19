From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpftools: decouple version from linux_latest
Date: Mon, 19 Sep 2022 14:55:18 +0000
Message-ID: <191746.rc974357199@nixpkgs.nixlore.dev>
In-Reply-To: <191746.patch.192b63e2250c@nixpkgs.nixlore.dev>
References: <191746@nixpkgs.nixlore.dev> <191746.patch.192b63e2250c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191746#discussion_r974357199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftools/default.nix b/pkgs/os-specific/linux/bpftools/default.nix
> @@ -1,14 +1,19 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    pname = "bpftools";
> -  inherit (linuxPackages_latest.kernel) version src;
> +  version = "5.19.8";
> +
> +  src = fetchurl {
> +    url = "mirror://kernel/linux/kernel/v5.x/linux-${version}.tar.xz";

```suggestion
    url = "mirror://kernel/linux/kernel/v${lib.versions.major version}.x/linux-${version}.tar.xz";
```
