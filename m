From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcitx5: add settings
Date: Thu, 27 Jul 2023 06:02:34 +0000
Message-ID: <244982.rc1275769450@nixpkgs.nixlore.dev>
In-Reply-To: <244982.patch.30bb15152e0e@nixpkgs.nixlore.dev>
References: <244982@nixpkgs.nixlore.dev> <244982.patch.30bb15152e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244982#discussion_r1275769450
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
> @@ -30,11 +69,30 @@ in
>    config = mkIf (im.enabled == "fcitx5") {
>      i18n.inputMethod.package = fcitx5Package;
>  
> +    environment.etc =
> +      let
> +        optionalFile = p: f: v: lib.optionalAttrs (v != { }) {
> +          "xdg/fcitx5/${p}".text = f v;

Can the system wide XDG_CONFIG_HOME be changed by environment variable or other method? Is there a better way to set it? Or can you read fcitx5 to check how it determine this file path such as reading from hard coded path or from others.
