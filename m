From: "YBeaugnon" <YBeaugnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: hooks support
Date: Sun, 21 May 2023 12:47:40 +0000
Message-ID: <232250.rc1199760439@nixpkgs.nixlore.dev>
In-Reply-To: <232250.rc1199165055@nixpkgs.nixlore.dev>
References: <232250@nixpkgs.nixlore.dev> <232250.rc1199165055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232250#discussion_r1199760439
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

Can we place symlink in the nix-store? If so that might be an approach.

Managing hooks outside NixOS is currently impossible, i see two approachs to "fix" this:

1.  Gate nixos managed hooks behind an enable option, i.e give the choice between nixos managed hooks or manually managed hooks.
2. Only delete hooks that are direct symlink to the nix-store while regenerating, this allow for manual hook to be implemented, even linking to the nix store via an indirect symlink. (Which you want to do if you are doing this because you need a gcroot.)

My preference would be option 2 i guess. But i'm not sure if removing non nixos managed hooks is really a problem, since it seems hard to do right now (cf. https://github.com/NixOS/nixpkgs/issues/51152 ), but it might break some hacky workarounds in the current state.
