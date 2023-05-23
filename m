From: "mberndt123" <mberndt123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Tue, 23 May 2023 14:16:57 +0000
Message-ID: <229767.rc1202418353@nixpkgs.nixlore.dev>
In-Reply-To: <229767.rc1200835361@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.rc1200835361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1202418353
X-GitHub-Login: mberndt123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -36,6 +36,15 @@ let
> [...]
> +        type = types.uniq (types.nullOr types.str);
> +        description = lib.mdDoc ''
> +          UUID of the stratis pool that the fs is located in
> +        '';
> +        example = "04c68063-90a5-4235-b9dd-6180098a20d9";
> +        default = null;
> +      };
> +

Yes, sure. But I don't see how that creates a problem. Due to how `attrsets.mapAttrs'` works, this is automatically deduplicated, so only one stage 1 service unit will be generated per pool.

I could put this information somewhere else, I just found it convenient this way.
