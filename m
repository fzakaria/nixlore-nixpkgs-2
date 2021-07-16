From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: load nix db if boot via bootloader
Date: Fri, 16 Jul 2021 16:40:54 +0000
Message-ID: <130383.rc671390191@nixpkgs.nixlore.dev>
In-Reply-To: <130383.patch.ba5bc4ad2c31@nixpkgs.nixlore.dev>
References: <130383@nixpkgs.nixlore.dev> <130383.patch.ba5bc4ad2c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130383#discussion_r671390191
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -598,17 +602,34 @@ in
> [...]
> +      else "";
> +
> +    systemd.services = if cfg.useBootLoader then {
> +      nix-load-db = {
> +        description = "Load nix db shared by host";
> +        wantedBy = [ "default.target" ];
> +        wants = ["boot.mount"];
> +        after = ["boot.mount"];

It may be nice to use a [RequiresMountsFor](https://www.freedesktop.org/software/systemd/man/systemd.unit.html#RequiresMountsFor=), but this doesn't seem to be exposed by [systemd.nix](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/system/boot/systemd.nix)
