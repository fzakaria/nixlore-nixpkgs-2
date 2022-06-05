From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgswitch: use buildGoModule
Date: Sun, 05 Jun 2022 03:34:18 +0000
Message-ID: <176244.rc889643607@nixpkgs.nixlore.dev>
In-Reply-To: <176244.rc889565773@nixpkgs.nixlore.dev>
References: <176244@nixpkgs.nixlore.dev> <176244.rc889565773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176244#discussion_r889643607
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

Ah, got it. Thanks!
