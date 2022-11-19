From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trival-builders: add pre and post build hooks to runCommandWith
Date: Sat, 19 Nov 2022 03:22:09 +0000
Message-ID: <201844.rc1027026114@nixpkgs.nixlore.dev>
In-Reply-To: <201844.patch.f5422c786dce@nixpkgs.nixlore.dev>
References: <201844@nixpkgs.nixlore.dev> <201844.patch.f5422c786dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201844#discussion_r1027026114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -76,9 +76,17 @@ rec {
> [...]
>      }: buildCommand:
> +    let
> +      buildCommand' = ''
> +        runHook preBuild
> +        ${buildCommand}
> +        runHook postBuild
> +      '';
> +    in

```suggestion
```
