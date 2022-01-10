From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Mon, 10 Jan 2022 11:18:07 +0000
Message-ID: <153211.rc781104596@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc781084046@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc781084046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r781104596
X-GitHub-Login: roberth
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

> this actually raises an interesting point: should modules include all modules they depend on?

We could take the module system in this direction, possibly checking `config` for correctness in this regard. This would slow down per-module eval a bit, but is scalable, unlike the current approach. This would be quite a radical change, that I don't think we need to make.

Instead, I expect that we'll be able identify sets of essential modules at a few points in the spectrum from "things that can remotely call them selves systems" to regular NixOS. This will make determining the correct `imports` largely a non-issue. Ultimately, the answer is a yes. We should import what we depend on.

>  lead us into the same kind of include hell we have in C code

I don't expect it to, but even if it does, this was an experimental feature and it won't be noticed by regular NixOS users; probably not even many module authors.
