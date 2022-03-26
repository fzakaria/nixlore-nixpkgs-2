From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: unbreak mixed Pulse/Pipewire setups
Date: Sat, 26 Mar 2022 10:37:26 +0000
Message-ID: <165231.rc835749271@nixpkgs.nixlore.dev>
In-Reply-To: <165231.rc835749076@nixpkgs.nixlore.dev>
References: <165231@nixpkgs.nixlore.dev> <165231.rc835749076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165231#discussion_r835749271
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -116,6 +116,16 @@ in {
>          };
>        };
>  
> +      audio = {
> +        enable = lib.mkOption {
> +          type = lib.types.bool;
> +          # this is for backwards compatibility

The path forward is to eventually default this to false, because there will be more PW-native audio-only clients (think EasyEffects), and you'd want to explicitly opt into using PW for audio.
