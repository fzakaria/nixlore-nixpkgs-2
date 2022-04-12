From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 12 Apr 2022 18:42:19 +0000
Message-ID: <161788.rc848761675@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.c21720a46ecd@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.c21720a46ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r848761675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -150,13 +150,35 @@ in rec {
> [...]
> +          documentation.nixos.enable = mkVMOverride false;
> +          environment.defaultPackages = mkVMOverride [ ];
> +
> +          virtualisation = {
> +            qemu.options = [ "-vga virtio" ];
> +            memorySize = 2048;
> +            emptyDiskImages = [ (8 * 1024) ];
> +          };

Would be nice to add comments explaining these.
