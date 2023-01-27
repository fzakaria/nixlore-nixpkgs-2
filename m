From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cri-o: add aufs, devmapper, and zfs to storageDrivers
Date: Fri, 27 Jan 2023 22:31:42 +0000
Message-ID: <213036.rc1089497941@nixpkgs.nixlore.dev>
In-Reply-To: <213036.patch.7d03f1aa9f1b@nixpkgs.nixlore.dev>
References: <213036@nixpkgs.nixlore.dev> <213036.patch.7d03f1aa9f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213036#discussion_r1089497941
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
> +      path = [ cfg.package ] ++ optional (cfg.storageDriver == "zfs") config.boot.zfs.package;

Please change it to how podman does this.

https://github.com/NixOS/nixpkgs/blob/4d628f4b73a6ed8dece33b40c8704d8164dd252d/nixos/modules/virtualisation/podman/default.nix#L8-L11
