From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/impure.nix: fix overlay directory check
Date: Mon, 16 Oct 2023 18:10:21 +0000
Message-ID: <249165.rc1361086229@nixpkgs.nixlore.dev>
In-Reply-To: <249165.patch.eace1c0daea6@nixpkgs.nixlore.dev>
References: <249165@nixpkgs.nixlore.dev> <249165.patch.eace1c0daea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249165#discussion_r1361086229
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -37,26 +37,35 @@ in
> [...]
>    overlays ? let
> -      isDir = path: builtins.pathExists (path + "/.");
> +      lib = import ../../lib;
> +      inherit (lib.filesystem) pathType;
> +      isDir = path: {
> +        symlink = builtins.pathExists (toString path + "/");
> +        directory = true;
> +      }.${pathType path} or false;

```suggestion
      isDir = path: {
        # This is hacky but the only way to check the path type of a symlink target
        symlink = builtins.pathExists (toString path + "/");
        directory = true;
      }.${pathType path} or false;
```
