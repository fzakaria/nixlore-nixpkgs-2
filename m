From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freshrss: fix permissions and add database test
Date: Fri, 06 Jan 2023 13:00:30 +0000
Message-ID: <209254.rc1063416955@nixpkgs.nixlore.dev>
In-Reply-To: <209254.patch.0e2787884e7d@nixpkgs.nixlore.dev>
References: <209254@nixpkgs.nixlore.dev> <209254.patch.0e2787884e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209254#discussion_r1063416955
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -116,12 +116,18 @@ in
> [...]
> +    };
> +  };
>  
>    config =
>      let
> -      systemd-hardening = {
> +      defaultServiceConfig = {
> +        ReadWritePaths = "$(cfg.dataDir)";

```suggestion
        ReadWritePaths = "${cfg.dataDir}";
```


As is:

```
Jan 06 21:54:29 futaba systemd[1]: /etc/systemd/system/freshrss-updater.service:33: ReadWritePaths= path is not absolute, ignoring: $(cfg.dataDir)
Jan 06 21:54:29 futaba systemd[1]: /etc/systemd/system/freshrss-config.service:32: ReadWritePaths= path is not absolute, ignoring: $(cfg.dataDir)

$ grep ReadWritePaths /etc/systemd/system/freshrss-updater.service
ReadWritePaths=$(cfg.dataDir)
```
