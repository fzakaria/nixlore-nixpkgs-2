From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: add darwin build
Date: Mon, 22 Mar 2021 13:41:54 +0000
Message-ID: <117217.rc598724710@nixpkgs.nixlore.dev>
In-Reply-To: <117217.patch.87f578a36fb3@nixpkgs.nixlore.dev>
References: <117217@nixpkgs.nixlore.dev> <117217.patch.87f578a36fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117217#discussion_r598724710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sshfs-fuse/common.nix b/pkgs/tools/filesystems/sshfs-fuse/common.nix
> @@ -0,0 +1,58 @@
> [...]
> +{ lib, stdenv, fetchFromGitHub
> +, meson, pkg-config, ninja, docutils, makeWrapper
> +, fuse3, macfuse-stubs, DiskArbitration, glib
> +, which, python3Packages
> +, openssh
> +}:
> +
> +let fuse = if stdenv.isDarwin then macfuse-stubs else fuse3;

```suggestion
let
  fuse = if stdenv.isDarwin then macfuse-stubs else fuse3;
```
