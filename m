From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 06:37:17 +0000
Message-ID: <221109.rc1138186283@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.b9a7ee3b5076@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.b9a7ee3b5076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138186283
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation/test.nix b/nixos/modules/misc/documentation/test.nix
> @@ -1,7 +1,7 @@
> -{ nixosLib, pkgsModule, runCommand }:
> +{ evalModules, pkgsModule, runCommand }:
>  
>  let
> -  sys = nixosLib.evalModules rec {
> +  sys = evalModules rec {

Chaged, because I made _experimental_ explicit via  `nixosLibExpermiental`. Howerver, this particular test shouldn't care, so we access the experimental target directly.
