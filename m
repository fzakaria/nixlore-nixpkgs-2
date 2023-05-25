From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open62541: 1.3.5 -> 1.3.6
Date: Thu, 25 May 2023 19:11:51 +0000
Message-ID: <231627.rc1205913329@nixpkgs.nixlore.dev>
In-Reply-To: <231627.patch.93cd9ddced6e@nixpkgs.nixlore.dev>
References: <231627@nixpkgs.nixlore.dev> <231627.patch.93cd9ddced6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231627#discussion_r1205913329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/open62541/default.nix b/pkgs/development/libraries/open62541/default.nix
> @@ -90,10 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    preCheck = let
>      disabledTests =
> -      lib.optionals (withEncryption == "mbedtls") [
> -        "encryption_basic128rsa15"
> -      ]
> -      ++ lib.optionals withPubSub [
> +      lib.optionals withPubSub [

```suggestion
    disabledTests = lib.optionals withPubSub [
```
