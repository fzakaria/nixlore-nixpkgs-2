From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: generate flake.nix alongside configuration.nix
Date: Wed, 31 Aug 2022 11:33:59 +0000
Message-ID: <189048.rc959475718@nixpkgs.nixlore.dev>
In-Reply-To: <189048.rc959285968@nixpkgs.nixlore.dev>
References: <189048@nixpkgs.nixlore.dev> <189048.rc959285968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189048#discussion_r959475718
X-GitHub-Login: MatthewCroughan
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

I think we want to avoid making the first flake.nix a user sees a functional programming heavy nightmare. I think the average person will be able to see that `nixos` is the hostname, especially if we document it. If they don't understand this connection, then they will have other issues, we are only obscuring it and actively hiding it from the user if we try to get rid of it. Ask yourself, what is a new NixOS user going to understand? The function `mapAttrs`? Or the string `nixos`?
