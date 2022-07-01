From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: allow custom partition- and filesystem layouts
Date: Fri, 01 Jul 2022 09:33:26 +0000
Message-ID: <178531.rc911795756@nixpkgs.nixlore.dev>
In-Reply-To: <178531.patch.87cd533a3287@nixpkgs.nixlore.dev>
References: <178531@nixpkgs.nixlore.dev> <178531.patch.87cd533a3287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178531#discussion_r911795756
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -942,7 +957,8 @@ in
>              # Sync with systemd's tmp.mount;
>              options = [ "mode=1777" "strictatime" "nosuid" "nodev" "size=${toString config.boot.tmpOnTmpfsSize}" ];
>            };
> -
> +      } else {}) //
> +      {
>          "/nix/${if cfg.writableStore then ".ro-store" else "store"}" =
>            mkIf cfg.useNixStoreImage

Might change this to `optionalAttrs` for consistency.
