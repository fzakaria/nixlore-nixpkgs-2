From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: systemd hardening
Date: Sat, 04 Dec 2021 12:10:33 +0000
Message-ID: <148543.rc762420076@nixpkgs.nixlore.dev>
In-Reply-To: <148543.rc762419650@nixpkgs.nixlore.dev>
References: <148543@nixpkgs.nixlore.dev> <148543.rc762419650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148543#discussion_r762420076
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

It was killed when it tried to call sched_setaffinity according to `journalctl _AUDIT_TYPE_NAME=SECCOMP`
