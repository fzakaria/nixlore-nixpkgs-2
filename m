From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 17:07:09 +0000
Message-ID: <149532.rc771844983@nixpkgs.nixlore.dev>
In-Reply-To: <149532.patch.1511e72b75b4@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.patch.1511e72b75b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771844983
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -1,30 +1,54 @@
> [...]
>        let
> -        extendNixOS = if cfg.nixos.includeAllModules then extendModules else noUserModules.extendModules;
> -        scrubbedEval = extendNixOS {
> -          modules = extraDocModules;
> -          specialArgs.pkgs = scrubDerivations "pkgs" pkgs;
> +        scrubbedEval = evalModules {
> +          modules = [ {
> +            nixpkgs.localSystem = config.nixpkgs.localSystem;

I don't think you should need this for docs.

Duplicating the `evalModules` logic is not great for maintainability. Would it be feasible to use `extendModules` when module filtering is supported by the module system itself?
