From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/netboot: repair testing
Date: Sun, 30 Apr 2023 23:04:00 +0000
Message-ID: <228346.rc1181312155@nixpkgs.nixlore.dev>
In-Reply-To: <228346.patch.95582ade4c1c@nixpkgs.nixlore.dev>
References: <228346@nixpkgs.nixlore.dev> <228346.patch.95582ade4c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228346#discussion_r1181312155
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -29,6 +29,22 @@ with lib;
> [...]
> +    virtualisation.mountHostNixStore = mkDefault false;
> +    # We need a Nix store image because the squashfs is not present
> +    # if you perform a direct boot, for example.
> +    virtualisation.useNixStoreImage = mkDefault true;
> +    # Though, we still want a writable store through .rw-store
> +    virtualisation.writableStore = mkDefault true;
> +    # Ideally, we might not want to test the network / firmware.
> +    virtualisation.directBoot = mkDefault true;

```
% nix-build -A biosNetboot nixos/tests/boot.nix
error: The option `virtualisation.directBoot' does not exist. Definition values:
       - In `/home/qyliss/src/nixpkgs/nixos/modules/installer/netboot/netboot.nix':
           {
             _type = "override";
             content = true;
             priority = 1000;
           }
(use '--show-trace' to show detailed location information)
```

We can't set virtualisation options in modules like this, can we, because they're not defined? Or did that change?
