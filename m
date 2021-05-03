From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: refactor zones from a list to attrset
Date: Mon, 03 May 2021 13:32:49 +0000
Message-ID: <121172.rc625087926@nixpkgs.nixlore.dev>
In-Reply-To: <121172.rc625054734@nixpkgs.nixlore.dev>
References: <121172@nixpkgs.nixlore.dev> <121172.rc625054734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121172#discussion_r625087926
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -8,32 +8,40 @@ let
> [...]
>      };
> -    extraConfig = mkOption {
> -      type = types.str;
> -      description = "Extra zone config to be appended at the end of the zone section.";
> -      default = "";
> +
> +    config = {
> +      name = mkDefault name;

Ended up keeping as-is, chat here - https://logs.nix.samueldr.com/nixos-dev/2021-05-03#1620048631-1620045059;
