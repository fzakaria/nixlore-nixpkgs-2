From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Mon, 10 Jan 2022 10:55:37 +0000
Message-ID: <153211.rc781084046@nixpkgs.nixlore.dev>
In-Reply-To: <153211.patch.be3967e351b6@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.patch.be3967e351b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r781084046
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs/test.nix b/nixos/modules/misc/nixpkgs/test.nix
> @@ -0,0 +1,8 @@
> +{ evalMinimalConfig, pkgs, lib, stdenv }:
> +lib.recurseIntoAttrs {
> +  invokeNixpkgsSimple =
> +    (evalMinimalConfig ({ config, modulesPath, ... }: {
> +      imports = [ (modulesPath + "/misc/nixpkgs.nix") ];

```suggestion
      imports = [ (modulesPath + "/misc/nixpkgs.nix") (modulesPath + "/misc/meta.nix") ];
```
