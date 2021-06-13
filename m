From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: temporarily disable bootstrap stdenv test
Date: Sun, 13 Jun 2021 14:56:56 +0000
Message-ID: <126734.rc650538004@nixpkgs.nixlore.dev>
In-Reply-To: <126734.patch.40ffedfb388d@nixpkgs.nixlore.dev>
References: <126734@nixpkgs.nixlore.dev> <126734.patch.40ffedfb388d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126734#discussion_r650538004
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -40,14 +41,11 @@ assert crossSystem == localSystem;
> [...]
> -  bootstrapLlvmVersion = if localSystem.isAarch64 then "11.1.0" else "7.1.0";
> -
>    useAppleSDKLibs = localSystem.isAarch64;
>    haveKRB5 = localSystem.isx86_64;
>  
>    # final toolchain is injected into llvmPackages_${finalLlvmVersion}
> -  finalLlvmVersion = if localSystem.isAarch64 then "11" else "7";
> +  finalLlvmVersion = lib.elemAt (lib.splitString "." bootstrapLlvmVersion) 0;

```suggestion
  finalLlvmVersion = lib.versions.major bootstrapLlvmVersion;
```
