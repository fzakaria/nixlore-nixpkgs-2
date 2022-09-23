From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add muldefs to ldFlags, and fix GHC targetPrefix on android
Date: Fri, 23 Sep 2022 18:59:22 +0000
Message-ID: <192633.rc978983321@nixpkgs.nixlore.dev>
In-Reply-To: <192633.patch.2fda814620c6@nixpkgs.nixlore.dev>
References: <192633@nixpkgs.nixlore.dev> <192633.patch.2fda814620c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192633#discussion_r978983321
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -50,6 +50,7 @@ let
>    # different from what we use. We make it four parts to conform with the existing
>    # standard more properly.
>    targetConfig = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config);
> +  prefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config + "-");

```suggestion
  targetPrefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config + "-");
```
