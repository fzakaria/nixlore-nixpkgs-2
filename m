From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add `allowDHCP` option
Date: Mon, 09 Jan 2023 15:13:02 +0000
Message-ID: <209068.rc1064749886@nixpkgs.nixlore.dev>
In-Reply-To: <209068.rc1064743475@nixpkgs.nixlore.dev>
References: <209068@nixpkgs.nixlore.dev> <209068.rc1064743475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209068#discussion_r1064749886
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -41,6 +41,20 @@ in
>        '';
>      };
>  
> +    allowDHCP = mkOption {
> +      default = attrByPath [ "settings" "dhcp" "enabled" ] false cfg;

`settings` might be `null` (for non-declarative setups) or an empty/incomplete attrset (for both semi- or fully declarative setups), so we can't be sure whether that attribute exists.
