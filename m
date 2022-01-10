From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Mon, 10 Jan 2022 11:04:11 +0000
Message-ID: <153211.rc781092981@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc781084046@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc781084046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r781092981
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

this actually raises an interesting point: should modules include all modules they depend on? to be useful in a minimal eval that may be essential, but it'll also lead us into the same kind of include hell we have in C code (and possibly even slow down evals) :(
