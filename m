From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: add settings option to supersede configFile
Date: Wed, 10 Jun 2020 17:50:34 +0000
Message-ID: <89781.rc438305337@nixpkgs.nixlore.dev>
In-Reply-To: <89781.rc437413712@nixpkgs.nixlore.dev>
References: <89781@nixpkgs.nixlore.dev> <89781.rc437413712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89781#discussion_r438305337
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -4,18 +4,58 @@ with lib;
> [...]
> +  meta.maintainers = with maintainers; [ mdlayher ];
>  
>    options.services.corerad = {
>      enable = mkEnableOption "CoreRAD IPv6 NDP RA daemon";
>  
> +    settings = mkOption {
> +      default = null;
> +      type = types.attrs;

Updated to use `types.uniq types.attrs` for now, thanks! Let me know if you'd like me to proceed with this PR as-is or if I should wait for yours.
