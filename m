From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cri-o: Update storage drivers & unit PATH
Date: Sat, 13 Feb 2021 22:20:25 +0000
Message-ID: <112443.rc575721149@nixpkgs.nixlore.dev>
In-Reply-To: <112443.rc575719633@nixpkgs.nixlore.dev>
References: <112443@nixpkgs.nixlore.dev> <112443.rc575719633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112443#discussion_r575721149
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
> @@ -126,7 +126,7 @@ in
>        documentation = [ "https://github.com/cri-o/cri-o" ];
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
> -      path = [ cfg.package ];
> +      path = [ cfg.package pkgs.conntrack-tools ] ++ optional (cfg.storageDriver == "zfs") pkgs.zfs;

I don't think that this will work with `zfsUnstable`/`enableUnstable`.

There should be an internal option in the zfs module indicating the package used.
That package should also be used here.
