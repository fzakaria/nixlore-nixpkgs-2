From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Tue, 14 Mar 2023 10:28:54 +0000
Message-ID: <221109.rc1135327804@nixpkgs.nixlore.dev>
In-Reply-To: <221109.r1338921475@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.r1338921475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1135327804
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config-standard.nix b/nixos/lib/eval-config-standard.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    # Locate Modules: Ensure custom modules are located to guarantee a better user experience.
> +    #                 Non-located modules are inline modules and ones imported from value instead
> +    #                 of a file reference from which the importer could infer the location.
> +    #                 For example when idiomatically consuming a public interface via
> +    #                 `flake.nixosModules.my-module` instead of a private one via - say -
> +    #                 `(flake + /modules/my-module.nix)`.
> +    modulesLocation = (builtins.unsafeGetAttrPos "modules" args).file or null;

The caller could "override" this behavior by pre-applying `setDefaultModuleLocation` to what would otherwise by the `modules`. So not exposing this as a parameter is ok. Perhaps it should be mentioned though? It's a nice thing to do for framework developers.
