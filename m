From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgswitch: use buildGoModule
Date: Sat, 04 Jun 2022 15:02:55 +0000
Message-ID: <176244.rc889565773@nixpkgs.nixlore.dev>
In-Reply-To: <176244.patch.2c01c6b3a967@nixpkgs.nixlore.dev>
References: <176244@nixpkgs.nixlore.dev> <176244.patch.2c01c6b3a967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176244#discussion_r889565773
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tgswitch/default.nix b/pkgs/applications/networking/cluster/tgswitch/default.nix
> @@ -10,7 +10,11 @@ buildGoPackage rec {
>      sha256 = "sha256-6hErfI7LEJFgOoJR8IF9jTSBwqbQYeGiwdeJShqxVQ0=";
>    };
>  
> -  goPackagePath = "github.com/warrensbox/tgswitch";
> +  vendorSha256 = null;
> +
> +  ldflags = [ "-s" "-w" ];

Can you add comments about these ldflags ? I guess `-s` is for stripping the symbols. not sure about `-w`.
