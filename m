From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: systemd hardening
Date: Sat, 04 Dec 2021 12:05:10 +0000
Message-ID: <148543.rc762419650@nixpkgs.nixlore.dev>
In-Reply-To: <148543.patch.67f102d8d8de@nixpkgs.nixlore.dev>
References: <148543@nixpkgs.nixlore.dev> <148543.patch.67f102d8d8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148543#discussion_r762419650
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -98,17 +98,52 @@ in {
> [...]
>          RuntimeDirectory = "knot";
>          StateDirectory = "knot";
>          StateDirectoryMode = "0700";
> -        PrivateDevices = true;
> -        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
>          SystemCallArchitectures = "native";
> -        Restart = "on-abort";
> +        SystemCallFilter = [

This breaks my knot instance:

```
: knot.service: Main process exited, code=killed, status=31/SYS
: knot.service: Failed with result 'signal'.
: Failed to start Authoritative-only DNS server from .cz domain registry.
: knot.service: Scheduled restart job, restart counter is at 5.
: Stopped Authoritative-only DNS server from .cz domain registry.
: knot.service: Start request repeated too quickly.
: knot.service: Failed with result 'signal'.
: Failed to start Authoritative-only DNS server from .cz domain registry.
```

I am not so sure which syscall causes this.
