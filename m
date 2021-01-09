From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: add renewKey option
Date: Sat, 09 Jan 2021 00:38:04 +0000
Message-ID: <107038.rc554261711@nixpkgs.nixlore.dev>
In-Reply-To: <107038.patch.01beccd54d0e@nixpkgs.nixlore.dev>
References: <107038@nixpkgs.nixlore.dev> <107038.patch.01beccd54d0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107038#discussion_r554261711
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -695,6 +697,12 @@ in
>                    description = "Length of the LUKS slot key derived with PBKDF2 in byte.";
>                  };
>  
> +                renewKey = mkOption {
> +                  default = true;
> +                  type = types.bool;
> +                  description = "Whether to regenerate a new LUKS key in the header (true), or do not regenerate it (false).";
> +                };

Code wise looks ok to me, but is there any security implications for setting this false? If yes, I think it would be better to have some warning here.
