From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: clean up configure script decision
Date: Fri, 02 Dec 2022 19:59:05 +0000
Message-ID: <204165.rc1038483093@nixpkgs.nixlore.dev>
In-Reply-To: <204165.patch.b7d5205f1af9@nixpkgs.nixlore.dev>
References: <204165@nixpkgs.nixlore.dev> <204165.patch.b7d5205f1af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204165#discussion_r1038483093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -85,28 +85,24 @@ let
> [...]
>            then "./config"
> -        else if stdenv.hostPlatform.isBSD && stdenv.hostPlatform.isx86_64
> -          then "./Configure BSD-x86_64"
> -        else if stdenv.hostPlatform.isBSD && stdenv.hostPlatform.isx86_32
> -          then "./Configure BSD-x86" + lib.optionalString (stdenv.hostPlatform.parsed.kernel.execFormat.name == "elf") "-elf"
>          else if stdenv.hostPlatform.isBSD
> -          then "./Configure BSD-generic${toString stdenv.hostPlatform.parsed.cpu.bits}"
> +          then if stdenv.hostPlatform.isx86_64 then"./Configure BSD-x86_64"

```suggestion
          then if stdenv.hostPlatform.isx86_64 then "./Configure BSD-x86_64"
```
