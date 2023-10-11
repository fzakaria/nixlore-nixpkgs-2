From: "fionera" <fionera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add extraPackages to streamNixShellImage
Date: Wed, 11 Oct 2023 19:59:13 +0000
Message-ID: <260064.rc1355704792@nixpkgs.nixlore.dev>
In-Reply-To: <260064.rc1352057475@nixpkgs.nixlore.dev>
References: <260064@nixpkgs.nixlore.dev> <260064.rc1352057475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260064#discussion_r1355704792
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1072,6 +1072,8 @@ rec {
>        command ? null
>      , # Same as `command`, but runs the command in a non-interactive shell instead. See `--run` in `man nix-shell`
>        run ? null
> +    , # Additional packages to add to the image, these will also be hardcoded into the exposed PATH
> +      extraPackages ? []

I provide the derivation that creates the FHSEnv as drv but also in extraPackages. In its shell parameter it has a script that executes everything which is given as parameter as normal command. Thats my workaround for using FHSEnv for arbitrary commands directly.

```
...
pkgs.dockerTools.buildNixShellImage {
  inherit drv;
  extraPackages = [
    drv
  ];
...
```

`monogon-nix -- /monogon-infra/k8s/apps/jenkins/build/agentlauncher`
