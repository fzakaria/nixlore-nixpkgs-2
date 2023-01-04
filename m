From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: update configuration
Date: Wed, 04 Jan 2023 08:40:16 +0000
Message-ID: <208605.rc1061244864@nixpkgs.nixlore.dev>
In-Reply-To: <208605.rc1061238018@nixpkgs.nixlore.dev>
References: <208605@nixpkgs.nixlore.dev> <208605.rc1061238018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208605#discussion_r1061244864
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -587,15 +590,17 @@ in
> [...]
>          RestrictRealtime = true;
>          RestrictSUIDSGID = true;
> +        RemoveIPC = true;
>          PrivateMounts = true;
>          # System Call Filtering
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @setuid @swap";
> +        SystemCallFilter = [ "~@cpu-emulation @debug @keyring @memlock @mount @obsolete @privileged @resources @setuid" "setrlimit" ];

This variant It won't work:
```
SystemCallFilter = [ "~@cpu-emulation @debug @keyring @memlock @mount @obsolete @privileged @resources @setuid setrlimit" ];
```
It is necessary that the configuration of the systemd file looks like this:
```
systemctl cat gitea
...
SystemCallFilter=~@cpu-emulation @debug @keyring @memlock @mount @obsolete @privileged @resources @setuid
SystemCallFilter=setrlimit
...
```
The first entry `SystemCallFilter` prohibits calls, and the second allows.
