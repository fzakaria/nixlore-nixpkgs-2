From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: Remove flags not recognized by clang
Date: Sun, 01 Dec 2024 09:28:34 +0000
Message-ID: <195972.rc1864798100@nixpkgs.nixlore.dev>
In-Reply-To: <195972.patch.26cb47adc3ad@nixpkgs.nixlore.dev>
References: <195972@nixpkgs.nixlore.dev> <195972.patch.26cb47adc3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195972#discussion_r1864798100
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -107,6 +107,11 @@ let
>      postPatch = ''
>        cd ./libraries/libapparmor
>      '';
> +    
> +    # -flto-partition=none is not recognized by Clang
> +    preConfigure = if (stdenv.cc.isClang or false) then ''

```suggestion
    preConfigure = lib.optionalString stdenv.cc.isClang ''
```
