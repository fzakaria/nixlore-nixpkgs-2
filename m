From: "erikreinert" <erikreinert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twingate: 1.0.60 -> 1.0.82
Date: Sat, 15 Jul 2023 23:44:22 +0000
Message-ID: <237847.rc1264584742@nixpkgs.nixlore.dev>
In-Reply-To: <237847.patch.932b4f077286@nixpkgs.nixlore.dev>
References: <237847@nixpkgs.nixlore.dev> <237847.patch.932b4f077286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237847#discussion_r1264584742
X-GitHub-Login: erikreinert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
> @@ -14,7 +14,7 @@ in {
>    config = mkIf cfg.enable {
>  
>      networking.firewall.checkReversePath = lib.mkDefault false;
> -    networking.networkmanager.enable = true;

Just wanted to note: This may still be required. I tried using this derivation as a patch in my personal dotfiles and `twingated` seems to fail when NetworkManager isn't there. I also ran into a non-related with issue with NetworkManager 1.42.x which seems to be related to this possibly: https://forum.twingate.com/t/error-libsdwan-configure-sdwan-dns-failed-to-add/212
