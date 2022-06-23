From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add option for explicitly named network interfaces
Date: Thu, 23 Jun 2022 19:07:54 +0000
Message-ID: <178290.rc905369746@nixpkgs.nixlore.dev>
In-Reply-To: <178290.patch.6ae3e7695e27@nixpkgs.nixlore.dev>
References: <178290@nixpkgs.nixlore.dev> <178290.patch.6ae3e7695e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178290#discussion_r905369746
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -511,7 +511,7 @@ in
>      virtualisation.vlans =
>        mkOption {
>          type = types.listOf types.ints.unsigned;
> -        default = [ 1 ];
> +        default = if config.virtualisation.interfaces == {} then [ 1 ] else [ ];

```suggestion
        default = if config.virtualisation.interfaces == {} then [ 1 ] else [ ];
        defaultText = lib.literalExpression ''if config.virtualisation.interfaces == {} then [ 1 ] else [ ]'';
```
