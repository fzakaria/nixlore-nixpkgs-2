From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/boot: qemu-flags -> qemu-common
Date: Wed, 29 Sep 2021 13:28:50 +0000
Message-ID: <139890.rc718513737@nixpkgs.nixlore.dev>
In-Reply-To: <139890.rc718512135@nixpkgs.nixlore.dev>
References: <139890@nixpkgs.nixlore.dev> <139890.rc718512135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139890#discussion_r718513737
X-GitHub-Login: Artturin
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

i did what was done in this commit [`b29c2f9` (#127933)](https://github.com/NixOS/nixpkgs/pull/127933/commits/b29c2f97c37f7cb4a1b3411ff9888a49873597d2)
