From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/boot/networkd: enable socket activation
Date: Thu, 28 May 2020 09:11:25 +0000
Message-ID: <89064.rc431693297@nixpkgs.nixlore.dev>
In-Reply-To: <89064.r419919809@nixpkgs.nixlore.dev>
References: <89064@nixpkgs.nixlore.dev> <89064.r419919809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89064#discussion_r431693297
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1192,6 +1193,10 @@ in
>          after = [ "systemd-udev-settle.service" ];
>        };
>  
> +      systemd.sockets.systemd-networkd = {
> +        wantedBy = [ "sockets.target" ];
> +      };
> +

dbus activation is missing from this PR - see https://github.com/NixOS/nixpkgs/pull/88158/files#diff-7d08c03fc593d925ed022e395579c866R1193.

Please also cherry-pick the timesyncd and resolved commits from #88158.
