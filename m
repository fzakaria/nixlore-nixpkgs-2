From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod: add reasonable timeout to nm-wait or users get stuck
Date: Mon, 07 Nov 2022 02:14:23 +0000
Message-ID: <199885.rc1014950020@nixpkgs.nixlore.dev>
In-Reply-To: <199885.patch.70a07ca702e3@nixpkgs.nixlore.dev>
References: <199885@nixpkgs.nixlore.dev> <199885.patch.70a07ca702e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199885#discussion_r1014950020
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -476,6 +476,7 @@ in {
>      };
>  
>      systemd.services.NetworkManager-wait-online = {
> +      serviceConfig.TimeoutSec = 15;

I suggest 10. Or is it much short?
