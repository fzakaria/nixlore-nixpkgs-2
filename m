From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wakeonlan: add types
Date: Sun, 31 Jan 2021 12:12:21 +0000
Message-ID: <111442.rc567416821@nixpkgs.nixlore.dev>
In-Reply-To: <111442.rc567415216@nixpkgs.nixlore.dev>
References: <111442@nixpkgs.nixlore.dev> <111442.rc567415216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111442#discussion_r567416821
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wakeonlan.nix b/nixos/modules/services/networking/wakeonlan.nix
> @@ -31,6 +31,21 @@ in
> [...]
> +        method = mkOption {
> +          type = types.enum [ "magicpacket" "password"];
> +          description = "Interface to enable for Wake-On-Lan.";
> +        };
> +        password = mkOption {
> +          default = "";
> +          type = types.str;
> +          description = "The password has the shape of six bytes in hexadecimal separated by a colon each.";

Like this for example:
```
type = types.strMatching "[a-fA-F0-9]{2}:([a-fA-F0-9]{2}:){4}[a-fA-F0-9]{2}"
```
