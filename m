From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycc: fix for darwin
Date: Wed, 20 Jul 2022 10:50:52 +0000
Message-ID: <181990.rc925461420@nixpkgs.nixlore.dev>
In-Reply-To: <181990.rc925452585@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev> <181990.rc925452585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990#discussion_r925461420
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14344,7 +14344,7 @@ with pkgs;
>      gconf = gnome2.GConf;
>    };
>  
> -  tinycc = callPackage ../development/compilers/tinycc { };
> +  tinycc = darwin.apple_sdk_11_0.callPackage ../development/compilers/tinycc { };

This is what go1.18 is doing, also note the platform doc in this ripgrep:

```
λ rg "darwin.apple_sdk_11_0.callPackage"
doc/stdenv/platform-notes.chapter.md
66:  `apple_sdk` in your derivation and use `pkgs.darwin.apple_sdk_11_0.callPackage` instead of `pkgs.callPackage`. On Linux, this will
67:  have the same effect as `pkgs.callPackage`, so you can use `pkgs.darwin.apple_sdk_11_0.callPackage` regardless of platform.

pkgs/top-level/all-packages.nix
13457:  go_1_18 = darwin.apple_sdk_11_0.callPackage ../development/compilers/go/1.18.nix {
21829:  buildGo118Package = darwin.apple_sdk_11_0.callPackage ../development/go-packages/generic {
21840:  buildGo118Module = darwin.apple_sdk_11_0.callPackage ../development/go-modules/generic {
```

> `apple_sdk` in your derivation and use `pkgs.darwin.apple_sdk_11_0.callPackage` instead of `pkgs.callPackage`. On Linux, this will have the same effect as `pkgs.callPackage`, so you can use `pkgs.darwin.apple_sdk_11_0.callPackage` regardless of platform.
