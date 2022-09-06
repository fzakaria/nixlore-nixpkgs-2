From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram: support built-in zram
Date: Tue, 06 Sep 2022 11:09:16 +0000
Message-ID: <188958.rc963576785@nixpkgs.nixlore.dev>
In-Reply-To: <188958.rc958457682@nixpkgs.nixlore.dev>
References: <188958@nixpkgs.nixlore.dev> <188958.rc958457682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188958#discussion_r963576785
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -177,9 +179,9 @@ in
>            serviceConfig = {
>              Type = "oneshot";
>              RemainAfterExit = true;
> -            ExecStartPre = "${modprobe} -r zram";
> -            ExecStart = "${modprobe} zram";
> -            ExecStop = "${modprobe} -r zram";
> +            ExecStartPre = "-${modprobe} -r zram";
> +            ExecStart = "-${modprobe} zram";

https://github.com/NixOS/nixpkgs/blob/be07c1bad9f639b1e739eaa94605d939efe759b5/nixos/modules/config/zram.nix#L130-L133
