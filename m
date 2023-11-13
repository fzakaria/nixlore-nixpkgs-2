From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 13 Nov 2023 20:49:28 +0000
Message-ID: <257525.rc1391689401@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1391675878@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1391675878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1391689401
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -416,13 +481,14 @@ let
> [...]
>  
> -          # We don't want to have any networking in the guest whatsoever.
> -          # Also, if any vlans are enabled, the guest will reboot
> -          # (with a different configuration for legacy reasons),
> -          # and spend 5 minutes waiting for the vlan interface to show up
> -          # (which will never happen).
> -          virtualisation.vlans = [];
> +          # We don't want to have any networking in the guest appart for the clevis tests.

I can put the context back, but it feels that the comment is wrong because we were able to go around that issue for our test
