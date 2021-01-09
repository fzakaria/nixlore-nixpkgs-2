From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: add renewKey option
Date: Sat, 09 Jan 2021 08:35:29 +0000
Message-ID: <107038.rc554310507@nixpkgs.nixlore.dev>
In-Reply-To: <107038.rc554261711@nixpkgs.nixlore.dev>
References: <107038@nixpkgs.nixlore.dev> <107038.rc554261711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107038#discussion_r554310507
X-GitHub-Login: hugolgst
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

Not really, it just makes the LUKS header persisting but it is already almost impossible to brute force it, so no need to renew it every time.
It is pretty useful if you want to backup it in case you forget the password.
Some other LUKS setups for instance on Ubuntu are not renewing the header by default.
