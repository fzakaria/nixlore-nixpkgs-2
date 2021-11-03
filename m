From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Wed, 03 Nov 2021 21:15:15 +0000
Message-ID: <144197.c960084349@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-960084349
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 144197` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
> 42 packages built:
> 😄

I’m still seeing build failures on both aarch64-darwin and x86_64-darwin. Your `nix-info` shows macOS 10.15, but I’m on macOS 12.0.1. It must be an issue with the new macOS release. Has anyone tried macOS 11?

```
4 packages failed to build:
dydisnix nix-index nix-serve nix-simple-deploy

$ uname -a
Darwin dyrstelice 21.1.0 Darwin Kernel Version 21.1.0: Wed Oct 13 17:33:01 PDT 2021; root:xnu-8019.41.5~1/RELEASE_ARM64_T6000 arm64 arm64 MacBookPro18,2 Darwin

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `""`
 - nixpkgs: `/Users/reckenrode/.cache/nixpkgs-review/pr-144197-5/nixpkgs`
 ```

```
3 packages failed to build:
nix-serve nix-simple-deploy nix-template

$ uname -a
Darwin iMac 21.1.0 Darwin Kernel Version 21.1.0: Wed Oct 13 17:33:23 PDT 2021; root:xnu-8019.41.5~1/RELEASE_X86_64 x86_64 i386 iMac18,3 Darwin

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(reckenrode): `""`
 - channels(root): `"nixpkgs-21.11pre304920.dd98b100651"`
 - nixpkgs: `/Users/reckenrode/.cache/nixpkgs-review/pr-144197-6/nixpkgs`
```
