From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Tue, 12 Sep 2023 21:16:00 +0000
Message-ID: <254647.rc1323586137@nixpkgs.nixlore.dev>
In-Reply-To: <254647.patch.a316aa58d9cd@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.patch.a316aa58d9cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1323586137
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -379,6 +380,52 @@ in {
> [...]
> +                mac-address-blacklist = "";
> +                mode = "infrastructure";
> +                ssid = "Home Wi-Fi";
> +              };
> +              wifi-security = {
> +                auth-alg = "open";
> +                key-mgmt = "wpa-psk";
> +                psk = "$PASSWORD";

There is a little name-clash here because the environment file will contain

$WORK_PASSWORD
$HOME_PASSWORD
$HOTEL1_PASSWORD

etct, right? Maybe then $PASSWORD is not an optimal example?
