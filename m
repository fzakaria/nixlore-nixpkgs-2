From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sun, 01 Jan 2023 00:03:10 +0000
Message-ID: <158486.rc1059689980@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.50788d2fb00e@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.50788d2fb00e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1059689980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -20,40 +20,51 @@ rec {
> [...]
> -        runAsRootFile = shellScript "run-as-root.sh" runAsRoot;
> -        runScriptFile = shellScript "run-script.sh" runScript;
> -        result = vmTools.runInLinuxVM (
> -          runCommand "singularity-image-${name}.img" {
> +  buildImage =
> +    let
> +      defaultSingularity = singularity;
> +    in

```suggestion
  buildImage =
```
