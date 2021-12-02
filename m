From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 17:58:21 +0000
Message-ID: <148186.rc761340379@nixpkgs.nixlore.dev>
In-Reply-To: <148186.rc760937567@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.rc760937567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761340379
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qcow.nix b/nixos/modules/virtualisation/qcow.nix
> @@ -0,0 +1,66 @@
> [...]
> +        default = "legacy";
> +        example = "efi";
> +        description = ''
> +          Type of partition table to use for the image, available options are <literal>legacy</literal>, <literal>efi</literal>, <literal>legacy+gpt</literal>, <literal>hybrid</literal> or <literal>none</literal>. For additional information about eacch option: <link>https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-disk-image.nix#L32</link>.
> +        '';
> +      };
> +      filesystemType = mkOption {
> +        type = types.str;

well after reading the code at https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-disk-image.nix again. I guess we can remove this option, since only ext4 is supported anyway. and its ignored if partitonTableType is set to none
