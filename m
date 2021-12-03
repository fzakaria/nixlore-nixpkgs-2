From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault{,bin}: 1.8.4 -> 1.9.0
Date: Fri, 03 Dec 2021 21:37:55 +0000
Message-ID: <147588.rc762301564@nixpkgs.nixlore.dev>
In-Reply-To: <147588.patch.6b973f9d1762@nixpkgs.nixlore.dev>
References: <147588@nixpkgs.nixlore.dev> <147588.patch.6b973f9d1762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147588#discussion_r762301564
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vault-postgresql.nix b/nixos/tests/vault-postgresql.nix
> @@ -64,6 +64,6 @@ import ./make-test-python.nix ({ pkgs, ... }:
>        machine.wait_for_unit("vault.service")
>        machine.wait_for_open_port(8200)
>        machine.succeed("vault operator init")
> -      machine.succeed("vault status | grep Sealed | grep true")
> +      machine.succeed("echo \"$(vault status)\" | grep Sealed | grep true")

Can we reuse the same method as the `vault` test? https://github.com/NixOS/nixpkgs/commit/cd687af9f4825f82cb7c77456d6ffdf826a44d31
