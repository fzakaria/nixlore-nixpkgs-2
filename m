From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: fix stripping
Date: Thu, 20 Jul 2023 09:48:50 +0000
Message-ID: <244449.rc1269222822@nixpkgs.nixlore.dev>
In-Reply-To: <244449.patch.69267c22f169@nixpkgs.nixlore.dev>
References: <244449@nixpkgs.nixlore.dev> <244449.patch.69267c22f169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244449#discussion_r1269222822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -91,7 +91,7 @@ let
>    # we just copy what we need from Glibc and use patchelf to make it
>    # work.
>    extraUtils = pkgs.runCommand "extra-utils"
> -    { nativeBuildInputs = [pkgs.buildPackages.nukeReferences];
> +    { nativeBuildInputs = [pkgs.buildPackages.nukeReferences pkgs.buildPackages.bintools];

```suggestion
    { nativeBuildInputs = with pkgs.buildPackages; [ nukeReferences bintools ];
```
