From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Thu, 25 May 2023 18:06:05 +0000
Message-ID: <229767.rc1205856321@nixpkgs.nixlore.dev>
In-Reply-To: <229767.rc1200835361@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.rc1200835361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1205856321
X-GitHub-Login: ElvishJerricco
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

On second thought, I think this makes the most sense. Associating it with the FS gives the most useful information.
