From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Sat, 08 Jan 2022 18:38:35 +0000
Message-ID: <153665.rc780697501@nixpkgs.nixlore.dev>
In-Reply-To: <153665.rc780696665@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.rc780696665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r780697501
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
> @@ -45,34 +47,36 @@ in
> [...]
>      environment.systemPackages = [ prl-tools ];
>  
>      boot.extraModulePackages = [ prl-tools ];
>  
> -    boot.kernelModules = [ "prl_tg" "prl_eth" "prl_fs" "prl_fs_freeze" ];
> +    boot.kernelModules = if aarch64 then [ "prl_fs" "prl_fs_freeze" "prl_notifier" "prl_tg" ] else [ "prl_fs" "prl_fs_freeze" "prl_tg" ];
>  
>      services.timesyncd.enable = false;

Yes, it is an issue. We should definitely patch prlcc, prltoolsd or whatever.

```
01-08 19:35:31.559 I /prlcc:1293:50d/ Running '/usr/bin/prldnd'
01-08 19:35:31.559 I /prlcc:1293:50d/ Running '/usr/bin/prlcp'
01-08 19:35:31.559 I /prlcc:1293:50d/ Running '/usr/bin/prlsga'
01-08 19:35:31.559 I /prlcc:1293:50d/ Running '/usr/bin/prlshprof'
01-08 19:35:31.559 F /prlcc:1299:513/ Error: failed to execute subprocess (errno 2)
```

---

Adding ```Restart = "always";``` to prlcp's user service suffices.
