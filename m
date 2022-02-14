From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] [RFT] nixos/pipewire: default to wireplumber
Date: Mon, 14 Feb 2022 14:11:52 +0000
Message-ID: <159546.rc805880512@nixpkgs.nixlore.dev>
In-Reply-To: <159546.patch.e67dd381d336@nixpkgs.nixlore.dev>
References: <159546@nixpkgs.nixlore.dev> <159546.patch.e67dd381d336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159546#discussion_r805880512
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -8,15 +8,18 @@ in
>  
>    options = {
>      services.pipewire.wireplumber = {
> -      enable = lib.mkEnableOption "A modular session / policy manager for PipeWire";
> +      enable = lib.mkOption {
> +        type = lib.types.bool;
> +        default = config.services.pipewire.enable;
> +        defaultText = lib.literalExpression "false";

```suggestion
        defaultText = lib.literalExpression "config.services.pipewire.enable";
```
