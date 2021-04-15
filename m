From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add options for better roaming
Date: Thu, 15 Apr 2021 16:40:47 +0000
Message-ID: <118583.rc614227717@nixpkgs.nixlore.dev>
In-Reply-To: <118583.rc613457850@nixpkgs.nixlore.dev>
References: <118583@nixpkgs.nixlore.dev> <118583.rc613457850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118583#discussion_r614227717
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -47,6 +66,16 @@ in {
>          description = "Force a specific wpa_supplicant driver.";
>        };
>  
> +      scanOnLowSignal = mkOption {
> +        type = types.bool;
> +        default = true;

wpa_supplicant (and every other 802.11 client probably) is already doing this: it rescans and connects to the best network available. It's just that, to save battery, it's doing that only if the signal drops to zero.
