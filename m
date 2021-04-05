From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add options for better roaming
Date: Mon, 05 Apr 2021 15:35:53 +0000
Message-ID: <118583.rc607156528@nixpkgs.nixlore.dev>
In-Reply-To: <118583.patch.0d082b464dcc@nixpkgs.nixlore.dev>
References: <118583@nixpkgs.nixlore.dev> <118583.patch.0d082b464dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118583#discussion_r607156528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -75,11 +101,48 @@ in {
> [...]
> +              # The list can be obtained by running this command
> +              # awk '
> +              #   /^# key_mgmt: /{ run=1 }
> +              #   /^#$/{ run=0 }
> +              #   /^# [A-Z0-9-]{2,}/{ if(run){printf("\"%s\"\n", $2)} }
> +              # ' /run/current-system/sw/share/doc/wpa_supplicant/wpa_supplicant.conf.example
> +              type = types.listOf (types.enum [
> +                "WPA-PSK"

Is WPA2 and WPA3 in here and just named differently?
