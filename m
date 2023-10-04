From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Wed, 04 Oct 2023 15:21:17 +0000
Message-ID: <250792.rc1346064425@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1343705770@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1343705770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1346064425
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

I believe there are ongoing efforts to remove most top-level `with lib;` statements, due to some language intricacies. There's also this page: https://nix.dev/recipes/best-practices#with-scopes, which uses `pkgs` as an example but lists out some of the concerns.

I think the most maintainable solution is to use an `inherit (lib) ...` at the top for the most used stuff (like `mkOption` and `types`), and just prepend `lib.` for every function you only use once or twice. That way, there's no need to maintain a big list of everything used up at the top, while still keeping most of the code relatively clean.

Output of `git log --grep "with lib"` shows some of the efforts:

![image](https://github.com/NixOS/nixpkgs/assets/14929991/fb0a1dd9-8f47-4470-aa87-fb99c1b83ef0)
