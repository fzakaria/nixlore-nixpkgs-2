From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: init at 1.5.31
Date: Wed, 29 Sep 2021 21:38:34 +0000
Message-ID: <138343.rc718904108@nixpkgs.nixlore.dev>
In-Reply-To: <138343.patch.40ec6c3010ee@nixpkgs.nixlore.dev>
References: <138343@nixpkgs.nixlore.dev> <138343.patch.40ec6c3010ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138343#discussion_r718904108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12006,7 +12006,9 @@ with pkgs;
>  
>    koka = haskell.lib.justStaticExecutables (haskellPackages.callPackage ../development/compilers/koka { });
>  
> -  kotlin = callPackage ../development/compilers/kotlin { };
> +  kotlin = (callPackage ../development/compilers/kotlin { }).default;
> +
> +  kotlin-native = (callPackage ../development/compilers/kotlin { }).native;

```suggestion
  inherit (callPackage ../development/compilers/kotlin { }) kotlin kotlin-native;
```
