From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mullvad-vpn: add mullvad-exclude wrapper & systemPackage
Date: Tue, 15 Nov 2022 16:38:08 +0000
Message-ID: <201338.rc1023021683@nixpkgs.nixlore.dev>
In-Reply-To: <201338.rc1022998086@nixpkgs.nixlore.dev>
References: <201338@nixpkgs.nixlore.dev> <201338.rc1022998086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201338#discussion_r1023021683
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
> @@ -14,6 +14,15 @@ with lib;
>        '';
>      };
>  
> +    enableExcludeWrapper = mkOption {
> +      type = types.bool;
> +      default = true;

I kept this as `true` by default because it's needed for full functionality, and most users would expect it to just work after enabling the service. This default is the least surprising to the majority of users.

I do understand the other side though, requiring an explicit opt-in could be better for more security conscious users, but I don't feel strongly either way.
