From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling to x86_64-darwin from aarch64-darwin seems broken
Date: Wed, 20 Jul 2022 13:40:32 +0000
Message-ID: <180771.c1190302282@nixpkgs.nixlore.dev>
In-Reply-To: <180771@nixpkgs.nixlore.dev>
References: <180771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180771#issuecomment-1190302282
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirm that other packages have this problem as well.
```
nix-repl> pkgs.pkgsCross.x86_64-darwin.wget      
error: don't yet have a `targetPackages.darwin.LibsystemCross for x86_64-apple-darwin`
«derivation 
nix-repl> pkgs.pkgsCross.x86_64-darwin.curl
error: don't yet have a `targetPackages.darwin.LibsystemCross for x86_64-apple-darwin`
«derivation 
nix-repl> pkgs.pkgsCross.x86_64-darwin.python
error: don't yet have a `targetPackages.darwin.LibsystemCross for x86_64-apple-darwin`
«derivation
```
It looks like LibsystemCross is missing and LibsystemCross only finded in [apple-sdk-11.0](https://github.com/NixOS/nixpkgs/blob/80ffac409746c8b3d0696ee96cc25ccf7ac22a27/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix#L61). Is there any way to switch apple-sdk to apple-sdk-11.0?

Edit 1:
Aarch64 darwin's sdk has LibsystemCross which mean it use version 11.0 sdk. But x86_64 darwin hasn't. [This line of code](https://github.com/NixOS/nixpkgs/blob/80ffac409746c8b3d0696ee96cc25ccf7ac22a27/pkgs/top-level/darwin-packages.nix#L45) shows that aarch64 uses version 11.0 of the sdk and x86_64 uses an older version of the sdk . So override the sdk version should fix this problem?
