From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: support additional FCC unlock scripts
Date: Wed, 30 Aug 2023 10:17:27 +0000
Message-ID: <252283.rc1310039982@nixpkgs.nixlore.dev>
In-Reply-To: <252283.rc1310024125@nixpkgs.nixlore.dev>
References: <252283@nixpkgs.nixlore.dev> <252283.rc1310024125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252283#discussion_r1310039982
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -387,7 +409,8 @@ in {
>        [ "networking" "networkmanager" "packages" ]
>        [ "networking" "networkmanager" "plugins" ])
>      (mkRenamedOptionModule [ "networking" "networkmanager" "useDnsmasq" ] [ "networking" "networkmanager" "dns" ])
> -    (mkRemovedOptionModule ["networking" "networkmanager" "dynamicHosts"] ''
> +    (mkRenamedOptionModule [ "networking" "networkmanager" "enableFccUnlock" ] [ "networking" "networkmanager" "enableBundledFccUnlockScripts" ])
> +    (mkRemovedOptionModule [ "networking" "networkmanager" "dynamicHosts" ] ''

I can split the rename into a commit before the actual change, sure.
