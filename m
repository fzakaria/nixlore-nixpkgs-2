From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Sat, 18 Nov 2023 17:11:00 +0000
Message-ID: <251162.rc1398241342@nixpkgs.nixlore.dev>
In-Reply-To: <251162.patch.e9e21be14888@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev> <251162.patch.e9e21be14888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#discussion_r1398241342
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/seatd.nix b/nixos/modules/services/desktops/seatd.nix
> @@ -39,8 +39,10 @@ in
>        restartIfChanged = false;
>  
>        serviceConfig = {
> -        Type = "simple";
> -        ExecStart = "${pkgs.seatd.bin}/bin/seatd -u ${cfg.user} -g ${cfg.group} -l ${cfg.logLevel}";
> +        Type = "notify";
> +        NotifyAccess = "all";

Is this needed? `NotifyAccess` will default to `main` since `Type = "notify"` is set. Is `main`? If `all` is needed, could the rationale be included as a comment please?

https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#NotifyAccess=
