From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add options for better roaming
Date: Sun, 02 May 2021 13:41:46 +0000
Message-ID: <118583.rc624697184@nixpkgs.nixlore.dev>
In-Reply-To: <118583.rc613457850@nixpkgs.nixlore.dev>
References: <118583@nixpkgs.nixlore.dev> <118583.rc613457850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118583#discussion_r624697184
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

The issue is about using iwd to save space in the minimal install, I don't think enabling roaming only here would help much: when you installing NixOS you're likely not walking around. Proper roaming is useful in you main machine, not the installer.
