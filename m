From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: Add secrets support
Date: Sun, 08 Aug 2021 13:58:51 +0000
Message-ID: <128192.rc684779553@nixpkgs.nixlore.dev>
In-Reply-To: <128192.patch.bf7d05e64d11@nixpkgs.nixlore.dev>
References: <128192@nixpkgs.nixlore.dev> <128192.patch.bf7d05e64d11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128192#discussion_r684779553
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
> @@ -282,16 +295,25 @@ in
>        };
>      };
>  
> -    systemd.services.keepalived = {
> +    systemd.services.keepalived = let
> +      finalConfigFile = if cfg.secretFile == null then keepalivedConf else "/var/run/keepalived/keepalived.conf";

```suggestion
      finalConfigFile = if cfg.secretFile == null then keepalivedConf else "/run/keepalived/keepalived.conf";
```

/var/run is just a symlink these days.
