From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: add darwin build
Date: Tue, 06 Apr 2021 01:06:37 +0000
Message-ID: <117217.rc607420569@nixpkgs.nixlore.dev>
In-Reply-To: <117217.patch.87f578a36fb3@nixpkgs.nixlore.dev>
References: <117217@nixpkgs.nixlore.dev> <117217.patch.87f578a36fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117217#discussion_r607420569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sshfs-fuse/default.nix b/pkgs/tools/filesystems/sshfs-fuse/default.nix
> @@ -1,52 +1,30 @@
> -{ lib, stdenv, fetchFromGitHub
> -, meson, pkg-config, ninja, docutils, makeWrapper
> -, fuse3, glib
> -, which, python3Packages
> -, openssh
> -}:
> +{ lib, stdenv, callPackage, fetchpatch, darwin }:

```suggestion
{ lib, stdenv, callPackage, fetchpatch, DiskArbitration }:
```

and add ``inherit (darwin.apple_sdk.frameworks) DiskArbitration;`` to the top level entry.
