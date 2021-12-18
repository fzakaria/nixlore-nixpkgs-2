From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 17:18:23 +0000
Message-ID: <149532.rc771845952@nixpkgs.nixlore.dev>
In-Reply-To: <149532.rc771844983@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.rc771844983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771845952
X-GitHub-Login: pennae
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

you're right, that isn't needed here. wonder where that even came from now, probably from attempts to put `nixpkgs.nix` into the sandbox (which failed anyway) :thinking: 

re `evalModules`: we really have to duplicate this because both parts of the build must run with `_module.check = false`, otherwise the build failed when were testing. not duplicating would be nice, but the savings of this PR come mostly from the docs build *not* reusing the eval we already have in any way. always open for suggestions though!
