From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox-image: Make virtualbox OVA generation more generic
Date: Wed, 01 Feb 2023 11:51:02 +0000
Message-ID: <196840.rc1093118037@nixpkgs.nixlore.dev>
In-Reply-To: <196840.patch.b9dab4855bab@nixpkgs.nixlore.dev>
References: <196840@nixpkgs.nixlore.dev> <196840.patch.b9dab4855bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196840#discussion_r1093118037
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
> @@ -107,6 +107,46 @@ in {
> [...]
> +        default = {
> +          name = "SATA";
> +          add = "sata";
> +          portcount = 4;
> +          bootable = "on";
> +          hostiocache = "on";
> +        };
> +        description = ''

Need `description = lib.mdDoc ''`.
