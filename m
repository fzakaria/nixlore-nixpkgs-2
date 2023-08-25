From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Fri, 25 Aug 2023 09:17:38 +0000
Message-ID: <251162.rc1305413044@nixpkgs.nixlore.dev>
In-Reply-To: <251162.rc1305393326@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev> <251162.rc1305393326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#discussion_r1305413044
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/seatd.nix b/nixos/tests/seatd.nix
> @@ -0,0 +1,58 @@
> +import ./make-test-python.nix ({ pkgs, ... }:
> +
> +let
> +  seatd-test = pkgs.writeTextFile {

I think [`writeShellApplication`](https://ryantm.github.io/nixpkgs/builders/trivial-builders/#trivial-builder-writeShellApplication) would be even better. Adding a shellcheck to the script makes it safer to hack on later.
