From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: support additional FCC unlock scripts
Date: Wed, 30 Aug 2023 10:03:50 +0000
Message-ID: <252283.rc1310024125@nixpkgs.nixlore.dev>
In-Reply-To: <252283.patch.5d3ca06db30c@nixpkgs.nixlore.dev>
References: <252283@nixpkgs.nixlore.dev> <252283.patch.5d3ca06db30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252283#discussion_r1310024125
X-GitHub-Login: jtojnar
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

Could you please extract the cleanups to a separate commit so that it is easier to review?
