From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Mon, 08 May 2023 11:25:36 +0000
Message-ID: <229767.rc1187332583@nixpkgs.nixlore.dev>
In-Reply-To: <229767.patch.765349d3450b@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.patch.765349d3450b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1187332583
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stratisroot.nix b/nixos/modules/system/boot/stratisroot.nix
> @@ -0,0 +1,68 @@
> [...]
> +      type = types.uniq types.str;
> +      description = lib.mdoc ''
> +        UUID of the stratis pool that the root fs is located in
> +      '';
> +      example = "04c68063-90a5-4235-b9dd-6180098a20d9";
> +    };
> +  };
> +  config = {

This will need to be behind a `mkIf` depending on if stratis is used in the config.
