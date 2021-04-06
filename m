From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: add darwin build
Date: Tue, 06 Apr 2021 01:06:13 +0000
Message-ID: <117217.rc607420441@nixpkgs.nixlore.dev>
In-Reply-To: <117217.patch.87f578a36fb3@nixpkgs.nixlore.dev>
References: <117217@nixpkgs.nixlore.dev> <117217.patch.87f578a36fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117217#discussion_r607420441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sshfs-fuse/default.nix b/pkgs/tools/filesystems/sshfs-fuse/default.nix
> @@ -1,52 +1,30 @@
> [...]
> -}:
> +{ lib, stdenv, callPackage, fetchpatch, darwin }:
>  
> -stdenv.mkDerivation rec {
> -  version = "3.7.1";
> -  pname = "sshfs-fuse";
> +let mkSSHFS = args: callPackage (import ./common.nix args) {
> +  inherit (darwin.apple_sdk.frameworks) DiskArbitration;

```suggestion
  inherit DiskArbitration;
```
