From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wakeonlan: add types
Date: Fri, 26 Mar 2021 11:49:33 +0000
Message-ID: <111442.rc602219618@nixpkgs.nixlore.dev>
In-Reply-To: <111442.rc571375787@nixpkgs.nixlore.dev>
References: <111442@nixpkgs.nixlore.dev> <111442.rc571375787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111442#discussion_r602219618
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wakeonlan.nix b/nixos/modules/services/networking/wakeonlan.nix
> @@ -31,6 +31,20 @@ in
> [...]
> +          description = "Interface to enable for Wake-On-Lan.";
> +        };
> +        method = mkOption {
> +          type = types.enum [ "magicpacket" "password"];
> +          description = "Wake-On-Lan method for this interface.";
> +        };
> +        password = mkOption {
> +          type = types.strMatching "[a-fA-F0-9]{2}:([a-fA-F0-9]{2}:){4}[a-fA-F0-9]{2}";

This parameter is lazily evaluated only if `method == "magicpacket"`, so I believe it's fine.
