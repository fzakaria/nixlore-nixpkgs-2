From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools: add pbzx and tbd tools on x86_64-darwin
Date: Mon, 18 Jul 2022 20:29:37 +0000
Message-ID: <181550.rc923829367@nixpkgs.nixlore.dev>
In-Reply-To: <181550.rc923268704@nixpkgs.nixlore.dev>
References: <181550@nixpkgs.nixlore.dev> <181550.rc923268704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181550#discussion_r923829367
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -105,16 +105,16 @@ in rec {
>        mkdir $out/include
>        cp -rd ${llvmPackages.libcxx.dev}/include/c++     $out/include
>  
> -      ${lib.optionalString targetPlatform.isAarch64 ''
> -        # copy .tbd assembly utils

I tried removing them from bootstrap-tools, but it failed when bootstrapping the 11.0 SDK stdenv on x86_64-darwin.

```
Fixing re-exports in /nix/store/9f9y4kc42mxq2m904xlcfqsb71filg9v-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation.tbd
/nix/store/widx73x0wvssv5c223s3ff3ixak19f0p-bootstrap-stage0-stdenv-darwin/setup: line 1408: rewrite-tbd: command not found
```
