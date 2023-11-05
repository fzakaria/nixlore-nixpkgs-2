From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printing: Add openFirewall option
Date: Sun, 05 Nov 2023 15:08:44 +0000
Message-ID: <176539.rc1382593321@nixpkgs.nixlore.dev>
In-Reply-To: <176539.patch.373bfdaa1315@nixpkgs.nixlore.dev>
References: <176539@nixpkgs.nixlore.dev> <176539.patch.373bfdaa1315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176539#discussion_r1382593321
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -108,6 +108,13 @@ let
>    containsGutenprint = pkgs: length (filterGutenprint pkgs) > 0;
>    getGutenprint = pkgs: head (filterGutenprint pkgs);
>  
> +  parsePorts = addresses: let
> +    splitAddress = addr: lib.strings.splitString ":" addr;

I don't think that this will work with IPv6 listen addresses.
