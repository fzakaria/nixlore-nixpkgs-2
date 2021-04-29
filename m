From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add options for better roaming
Date: Thu, 29 Apr 2021 21:14:11 +0000
Message-ID: <118583.rc623402851@nixpkgs.nixlore.dev>
In-Reply-To: <118583.rc613457850@nixpkgs.nixlore.dev>
References: <118583@nixpkgs.nixlore.dev> <118583.rc613457850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118583#discussion_r623402851
X-GitHub-Login: bb2020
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

What about enabling it by default only for minimal ISO? That would solve #105560 while keeping the existing behavior for normal installation.
