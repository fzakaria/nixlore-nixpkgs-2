From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: add kernel module msr
Date: Wed, 17 Nov 2021 21:00:51 +0000
Message-ID: <146422.rc751632657@nixpkgs.nixlore.dev>
In-Reply-To: <146422.rc751560367@nixpkgs.nixlore.dev>
References: <146422@nixpkgs.nixlore.dev> <146422.rc751560367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146422#discussion_r751632657
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -51,14 +51,15 @@ with lib;
> [...]
>      systemd.services.xmrig = {
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
>        description = "XMRig Mining Software Service";
>        serviceConfig = {
>          ExecStartPre = "${cfg.package}/bin/xmrig --config=${configFile} --dry-run";
>          ExecStart = "${cfg.package}/bin/xmrig --config=${configFile}";
> -        DynamicUser = true;

According to the [documentation](https://www.freedesktop.org/software/systemd/man/systemd.service.html#id-1.8.3.6.2.4), something like this:

```
ExecStartPre = "!${pkgs.xmrig}/scripts/randomx_boost.sh"
``` 

However, this is assuming the scripts are in the package. Also, it is probably better to patch out the `modprobe msr` part.
