From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wakeonlan: add types
Date: Sun, 31 Jan 2021 11:59:40 +0000
Message-ID: <111442.rc567415272@nixpkgs.nixlore.dev>
In-Reply-To: <111442.patch.087011cc68bc@nixpkgs.nixlore.dev>
References: <111442@nixpkgs.nixlore.dev> <111442.patch.087011cc68bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111442#discussion_r567415272
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wakeonlan.nix b/nixos/modules/services/networking/wakeonlan.nix
> @@ -31,6 +31,21 @@ in
>  
>      services.wakeonlan.interfaces = mkOption {
>        default = [ ];
> +      type = types.listOf (types.submodule { options = {
> +        interface = mkOption {

I think this should be converted to attrsOf, since specifying the same interface multiple times will have unintended consequences.
