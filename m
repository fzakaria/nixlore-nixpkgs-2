From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: fix define-tag option
Date: Sat, 29 May 2021 12:09:50 +0000
Message-ID: <124799.rc641930772@nixpkgs.nixlore.dev>
In-Reply-To: <124799.rc641930561@nixpkgs.nixlore.dev>
References: <124799@nixpkgs.nixlore.dev> <124799.rc641930561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124799#discussion_r641930772
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/unbound.nix b/nixos/tests/unbound.nix
> @@ -63,6 +63,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
>            enable = true;
>            settings = {
>              server = {
> +              define-tag = [ "local" "test" ];
>                interface = [ "192.168.0.1" "fd21::1" "::1" "127.0.0.1" ];
>                access-control = [ "192.168.0.0/24 allow" "fd21::/64 allow" "::1 allow" "127.0.0.0/8 allow" ];

Yes, that's why I define these tags before anything else.
