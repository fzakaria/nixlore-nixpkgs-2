From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add options for better roaming
Date: Thu, 15 Apr 2021 12:08:27 +0000
Message-ID: <118583.rc614011001@nixpkgs.nixlore.dev>
In-Reply-To: <118583.rc613457850@nixpkgs.nixlore.dev>
References: <118583@nixpkgs.nixlore.dev> <118583.rc613457850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118583#discussion_r614011001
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

I'm enabling this by default because it makes roaming "just work". Without this users would probably just assume (as in https://github.com/NixOS/nixpkgs/issues/105560) roaming in wpa_supplicant doesn't work.
It can be debated, but I think the benefit of working roaming outweights saving battery percents, though I haven't tried to quantify the impact.
