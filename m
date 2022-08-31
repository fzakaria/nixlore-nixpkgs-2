From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: generate flake.nix alongside configuration.nix
Date: Wed, 31 Aug 2022 10:39:10 +0000
Message-ID: <189048.rc959431168@nixpkgs.nixlore.dev>
In-Reply-To: <189048.patch.8199496e6b88@nixpkgs.nixlore.dev>
References: <189048@nixpkgs.nixlore.dev> <189048.patch.8199496e6b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189048#discussion_r959431168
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
> +      system = $system;

```suggestion
```

This is already in `hardware-configuration.nix`.
