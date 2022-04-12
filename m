From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ipfs: Only set ReadWritePaths when hardened
Date: Tue, 12 Apr 2022 08:48:24 +0000
Message-ID: <166340.rc848162337@nixpkgs.nixlore.dev>
In-Reply-To: <166340.patch.72d6d73e3750@nixpkgs.nixlore.dev>
References: <166340@nixpkgs.nixlore.dev> <166340.patch.72d6d73e3750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166340#discussion_r848162337
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -280,7 +280,7 @@ in
>          User = cfg.user;
>          Group = cfg.group;
>          StateDirectory = "";
> -        ReadWritePaths = [ "" cfg.dataDir ];
> +        ReadWritePaths = optionals cfg.autoMount [ "" cfg.dataDir ];

```suggestion
        ReadWritePaths = optionals (!cfg.autoMount) [ "" cfg.dataDir ];
```
This condition needs to be inverted.
