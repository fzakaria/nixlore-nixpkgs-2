From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cri-o: Update storage drivers & unit PATH
Date: Sat, 13 Feb 2021 22:05:45 +0000
Message-ID: <112443.rc575719633@nixpkgs.nixlore.dev>
In-Reply-To: <112443.patch.7d03f1aa9f1b@nixpkgs.nixlore.dev>
References: <112443@nixpkgs.nixlore.dev> <112443.patch.7d03f1aa9f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112443#discussion_r575719633
X-GitHub-Login: zowoq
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

`conntrack-tools` can be added to the [`cri-o`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/cri-o/wrapper.nix) wrapper.

I guess `zfs` is fine here as it's optional unless it can be passed to `extraPackages` from the module?
