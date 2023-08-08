From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.hasPkgConfigModules: allow checking multiple pkg-config mods
Date: Tue, 08 Aug 2023 12:33:38 +0000
Message-ID: <247920.rc1287051798@nixpkgs.nixlore.dev>
In-Reply-To: <247920.patch.feabc3db0fa3@nixpkgs.nixlore.dev>
References: <247920@nixpkgs.nixlore.dev> <247920.patch.feabc3db0fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247920#discussion_r1287051798
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -137,7 +137,14 @@
>          in
>            nixosTesting.simpleTest calledTest;
>  
> -  hasPkgConfigModule = callPackage ./hasPkgConfigModule/tester.nix { };
> +  hasPkgConfigModule =
> +    { moduleName, ... }@args:
> +    lib.warn "testers.hasPkgConfigModule has been deprecated in favor of testers.hasPkgConfigModules. It accepts a list of strings via the moduleNames argument instead of of a single moduleName." (

```suggestion
    lib.warn "testers.hasPkgConfigModule has been deprecated in favor of testers.hasPkgConfigModules. It accepts a list of strings via the moduleNames argument instead of a single moduleName." (
```
