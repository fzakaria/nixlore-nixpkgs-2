From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/boot: qemu-flags -> qemu-common
Date: Wed, 29 Sep 2021 13:27:12 +0000
Message-ID: <139890.rc718512135@nixpkgs.nixlore.dev>
In-Reply-To: <139890.patch.c34905f516e6@nixpkgs.nixlore.dev>
References: <139890@nixpkgs.nixlore.dev> <139890.patch.c34905f516e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139890#discussion_r718512135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
> @@ -4,10 +4,10 @@
>  }:
>  
>  with import ../lib/testing-python.nix { inherit system pkgs; };
> -with import ../lib/qemu-flags.nix { inherit pkgs; };
>  with pkgs.lib;
>  
>  let
> +  qemu-common = import ../lib/qemu-common.nix { inherit (pkgs) lib pkgs; };

Maybe we can use callPackage here without inherit?
