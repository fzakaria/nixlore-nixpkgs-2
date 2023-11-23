From: "sinanmohd" <sinanmohd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Thu, 23 Nov 2023 01:59:24 +0000
Message-ID: <251162.rc1402854401@nixpkgs.nixlore.dev>
In-Reply-To: <251162.rc1398241342@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev> <251162.rc1398241342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#discussion_r1402854401
X-GitHub-Login: sinanmohd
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

the readiness notification is send by a child process

```
                             +----- sdnotify-wrapper, child ----------- notify_systemd() -- return 0;
sdnotify-wrapper --------- fork() --- exec(seatd) --------------| ready |-------- - - -  -
```

1. [https://skarnet.org/software/misc/sdnotify-wrapper.c](https://skarnet.org/software/misc/sdnotify-wrapper.c)
