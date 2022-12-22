From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: exclude default gateway route for bridged interfaces with networkd
Date: Thu, 22 Dec 2022 17:19:44 +0000
Message-ID: <166179.rc1055681198@nixpkgs.nixlore.dev>
In-Reply-To: <166179.patch.d2553e0561eb@nixpkgs.nixlore.dev>
References: <166179@nixpkgs.nixlore.dev> <166179.patch.d2553e0561eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166179#discussion_r1055681198
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -174,6 +174,9 @@ in
>            nameValuePair "40-${bi}" (mkMerge [ (genericNetwork (mkOverride 999)) {
>              DHCP = mkOverride 0 (dhcpStr false);
>              networkConfig.Bridge = name;
> +            # define an empty route attribute to exclude any defaultGateway config
> +            # for the ensalved interfaces to the bridge

enslaved
