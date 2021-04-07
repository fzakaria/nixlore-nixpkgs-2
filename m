From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yubikey-manager: 3.1.2 -> 4.0.1
Date: Wed, 07 Apr 2021 18:26:11 +0000
Message-ID: <118725.rc608892203@nixpkgs.nixlore.dev>
In-Reply-To: <118725.rc608687121@nixpkgs.nixlore.dev>
References: <118725@nixpkgs.nixlore.dev> <118725.rc608687121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118725#discussion_r608892203
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
> @@ -11,7 +12,17 @@
>  , pyusb
>  , requests
>  }:
> -
> +let
> +  # https://github.com/solokeys/solo-python/issues/110#issuecomment-802945287
> +  fido2_0_8_1 = fido2.overridePythonAttrs(oldAttrs: rec {

Done! Thanks for reviewing this so quickly, @drewrisinger and @prusnak!
