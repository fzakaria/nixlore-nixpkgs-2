From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram: support built-in zram
Date: Tue, 30 Aug 2022 14:26:02 +0000
Message-ID: <188958.rc958554555@nixpkgs.nixlore.dev>
In-Reply-To: <188958.rc958457682@nixpkgs.nixlore.dev>
References: <188958@nixpkgs.nixlore.dev> <188958.rc958457682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188958#discussion_r958554555
X-GitHub-Login: rapenne-s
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

I can't find it where it is defined. I only see the `boot.kernelParams` but I don't think it would apply without rebooting.
