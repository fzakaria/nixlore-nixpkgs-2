From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 17 Mar 2023 06:39:12 +0000
Message-ID: <219942.rc1139829937@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1139829937
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
> @@ -0,0 +1,210 @@
> [...]
> +            script =
> +              let
> +                cfgLine = name: value: ''
> +                  ${name}=${builtins.toString value}
> +                '';
> +                cfgFile = fileName: properties: pkgs.writeTextDir fileName ''
> +                  ${lib.concatStringsSep "" (pkgs.lib.mapAttrsToList cfgLine properties)}
> +                '';

```suggestion
cfgFile = fileName: properties: pkgs.writeTextDir fileName (
  concatStringsSep "\n" (mapAttrsToList (n: v: ${n}=${toString v}) properties)
);
```

there is no need to template-substitute what is already a string into an empty string. With this change, cfgLine can also be dropped.
