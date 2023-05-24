From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: fix diskless VMs (round 2)
Date: Wed, 24 May 2023 22:28:31 +0000
Message-ID: <233847.c1562008335@nixpkgs.nixlore.dev>
In-Reply-To: <233847@nixpkgs.nixlore.dev>
References: <233847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233847#issuecomment-1562008335
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks `virtualisation.mountHostNixStore`:
> 
> ```nix
> nixosTest {
>   name = "test";
>   nodes.machine = {
>     virtualisation.mountHostNixStore = false;
>   };
>   testScript = "";
> }
> ```
> 
> ```
> error: dynamic attribute '"/nix/store"' already defined at /home/qyliss/src/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix:1099:9
> 
>        at /home/qyliss/src/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix:1089:9:
> 
>          1088|         };
>          1089|         "/nix/${if cfg.writableStore then ".ro-store" else "store"}" = lib.mkIf cfg.useNixStoreImage {
>              |         ^
>          1090|           device = "${lookupDriveDeviceName "nix-store" cfg.qemu.drives}";
> (use '--show-trace' to show detailed location information)
> ```

This is now fixed via "let's not do that overlay cleanup now" because it's not the root cause of the revert which is unrelated to the contents of that PR.
