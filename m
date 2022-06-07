From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Tue, 07 Jun 2022 15:03:04 +0000
Message-ID: <176694.rc891350679@nixpkgs.nixlore.dev>
In-Reply-To: <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev> <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#discussion_r891350679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo_cross.nix b/pkgs/development/compilers/rust/cargo_cross.nix
> @@ -0,0 +1,14 @@
> +{ runCommand, stdenv, lib, pkgsBuildBuild, makeShellWrapper, rustc }:
> +
> +runCommand "${stdenv.targetPlatform.config}-cargo-${lib.getVersion pkgsBuildBuild.cargo}" {
> +
> +  # Use depsBuildBuild or it tries to use target-runtimeShell
> +  depsBuildBuild = [ makeShellWrapper ];
> +

```suggestion
  # Use depsBuildBuild or it tries to use target-runtimeShell
  depsBuildBuild = [ makeShellWrapper ];
```
