From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: generate flake.nix alongside configuration.nix
Date: Wed, 31 Aug 2022 10:51:51 +0000
Message-ID: <189048.rc959441265@nixpkgs.nixlore.dev>
In-Reply-To: <189048.rc959285968@nixpkgs.nixlore.dev>
References: <189048@nixpkgs.nixlore.dev> <189048.rc959285968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189048#discussion_r959441265
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -632,6 +632,19 @@ sub generateXserverConfig {
>      }
>  }
> 
> +my $flakeConfig = <<EOF;
> +{
> +  outputs = { self, nixpkgs }: {
> +    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {

This pattern requires all configurations to be evaluated. I'd leave it as is, or at least switch it around.

```suggestion
    nixosConfigurations.nixos = nixpkgs.lib.mapAttrs (attrName: sys: nixpkgs.lib.nixosSystem (args // {
      modules = [
        ({ lib, ... }: { system.config.networking.hostName = lib.mkDefault attrName; })
      ] ++ sys.modules;
    }) {
      localhost = [ ./configuration.nix ];
    };
```

This is still reinventing the wheel though and should be deduplicated with the NixOS test framework (after https://github.com/NixOS/nixpkgs/pull/176557). (I guess also NixOps, but I'm not as confident that we can pull it off there and it has other priorities at this time)
