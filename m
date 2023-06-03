From: "YBeaugnon" <YBeaugnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: hooks support
Date: Sat, 03 Jun 2023 14:17:41 +0000
Message-ID: <232250.rc1215559820@nixpkgs.nixlore.dev>
In-Reply-To: <232250.rc1199165055@nixpkgs.nixlore.dev>
References: <232250@nixpkgs.nixlore.dev> <232250.rc1199165055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232250#discussion_r1215559820
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -335,6 +397,15 @@ in
> [...]
>            ln -s --force ${ovmfpackage}/FV/OVMF_VARS.fd /run/${dirName}/nix-ovmf/
>          '')}
> +
> +        # Symlink hooks to /var/lib/libvirt
> +        ${concatStringsSep "\n" (map (driver:
> +          ''
> +          mkdir -p /var/lib/${dirName}/hooks/${driver}.d
> +          rm -rf /var/lib/${dirName}/hooks/${driver}.d/*

Marking this as resolved :)
