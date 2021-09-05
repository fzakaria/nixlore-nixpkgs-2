From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-gmmlib: set meta.platforms ot linux to unbreak it on i686
Date: Sun, 05 Sep 2021 01:34:43 +0000
Message-ID: <136738.rc702349507@nixpkgs.nixlore.dev>
In-Reply-To: <136738.patch.ddf5a5ec291e@nixpkgs.nixlore.dev>
References: <136738@nixpkgs.nixlore.dev> <136738.patch.ddf5a5ec291e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136738#discussion_r702349507
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-gmmlib/default.nix b/pkgs/development/libraries/intel-gmmlib/default.nix
> @@ -24,7 +26,7 @@ stdenv.mkDerivation rec {
>        and buffer management for the Intel(R) Graphics Compute Runtime for
>        OpenCL(TM) and the Intel(R) Media Driver for VAAPI.
>      '';
> -    platforms = [ "x86_64-linux" ];
> +    platforms = platforms.linux;

```suggestion
    platforms = [ "x86_64-linux" "i686-linux" ];
```
only supports x86 linux
https://github.com/intel/gmmlib#supported-platforms
