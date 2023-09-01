From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/impure.nix: fix overlay directory check
Date: Fri, 01 Sep 2023 15:36:04 +0000
Message-ID: <249165.rc1313190991@nixpkgs.nixlore.dev>
In-Reply-To: <249165.patch.eace1c0daea6@nixpkgs.nixlore.dev>
References: <249165@nixpkgs.nixlore.dev> <249165.patch.eace1c0daea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249165#discussion_r1313190991
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -37,7 +37,11 @@ in
> [...]
>    # fix-point made by Nixpkgs.
>    overlays ? let
> -      isDir = path: builtins.pathExists (path + "/.");
> +      isDir = path: let
> +        parent = dirOf path;
> +        base = baseNameOf path;
> +        type = (builtins.readDir parent).${base} or null;
> +      in (/. + path) == /. || type == "directory";

```suggestion
      isDir = path: builtins.pathExists (path + "/");
```

We can just remove the `.` for now, it was never necessary in the first place I'm pretty sure.
