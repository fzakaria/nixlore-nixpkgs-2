From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/package-management: replace name with pname&version
Date: Wed, 28 Jul 2021 11:11:02 +0000
Message-ID: <131718.rc678203110@nixpkgs.nixlore.dev>
In-Reply-To: <131718.patch.eb48ac909a5c@nixpkgs.nixlore.dev>
References: <131718@nixpkgs.nixlore.dev> <131718.patch.eb48ac909a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131718#discussion_r678203110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/checkinstall/default.nix b/pkgs/tools/package-management/checkinstall/default.nix
> @@ -2,11 +2,12 @@
> [...]
> -  name = "checkinstall-1.6.2";
> +stdenv.mkDerivation rec {
> +  pname = "checkinstall";
> +  version = "1.6.2";
>  
>    src = fetchurl {
> -    url = "http://www.asic-linux.com.mx/~izto/checkinstall/files/source/checkinstall-1.6.2.tar.gz";
> +    url = "http://www.asic-linux.com.mx/~izto/checkinstall/files/source/checkinstall-${version}.tar.gz";

```suggestion
    url = "https://www.asic-linux.com.mx/~izto/checkinstall/files/source/checkinstall-${version}.tar.gz";
```
