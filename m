From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: fix cross-compilation
Date: Tue, 27 Jul 2021 09:11:20 +0000
Message-ID: <131653.rc677266974@nixpkgs.nixlore.dev>
In-Reply-To: <131653.patch.6042dd28cfba@nixpkgs.nixlore.dev>
References: <131653@nixpkgs.nixlore.dev> <131653.patch.6042dd28cfba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131653#discussion_r677266974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpg-error/default.nix b/pkgs/development/libraries/libgpg-error/default.nix
> @@ -24,6 +24,10 @@ in stdenv.mkDerivation (rec {
>      sha256 = "sha256-/AfnD2xhX4xPWQqON6m43S4soelAj45gRZxnRSuSXiM=";
>    };
> 
> +  # 1.42 breaks (some?) cross-compilation (e.g. x86_64 -> aarch64).
> +  # Backporting this fix (merged in upstream master but no release cut) by David Michael <fedora.dm0@gmail.com> https://dev.gnupg.org/rE33593864cd54143db594c4237bba41e14179061c
> +  patches = lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) ./fix-1.42-cross-compilation.patch;

```suggestion
  patches = [
    ./fix-1.42-cross-compilation.patch;
  ];
```
we target staging anyway.
