From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wakeonlan: add types
Date: Sun, 31 Jan 2021 12:06:44 +0000
Message-ID: <111442.rc567416189@nixpkgs.nixlore.dev>
In-Reply-To: <111442.rc567415118@nixpkgs.nixlore.dev>
References: <111442@nixpkgs.nixlore.dev> <111442.rc567415118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111442#discussion_r567416189
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wakeonlan.nix b/nixos/modules/services/networking/wakeonlan.nix
> @@ -31,6 +31,21 @@ in
> [...]
> +          description = "Interface to enable for Wake-On-Lan.";
> +        };
> +        method = mkOption {
> +          type = types.enum [ "magicpacket" "password"];
> +          description = "Interface to enable for Wake-On-Lan.";
> +        };
> +        password = mkOption {
> +          default = "";

Having the default would cause this to build but not work if you specify method = "password", but no password
