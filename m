From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: add haskellPackages type
Date: Mon, 01 Feb 2021 14:07:39 +0000
Message-ID: <111451.rc567850611@nixpkgs.nixlore.dev>
In-Reply-To: <111451.rc567434993@nixpkgs.nixlore.dev>
References: <111451@nixpkgs.nixlore.dev> <111451.rc567434993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111451#discussion_r567850611
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
> @@ -43,6 +43,7 @@ in {
>        haskellPackages = mkOption {
>          default = pkgs.haskellPackages;
>          defaultText = "pkgs.haskellPackages";
> +        type = types.package;

@turboMaCk doesn't seem possible, because the module needs it for `ghcWithPackages` for example. You might be thinking of the `extraPackages` option instead.
