From: "iliana" <iliana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: make sure all kernel modules are loaded before creating swap devices.
Date: Mon, 26 Jun 2023 02:53:43 +0000
Message-ID: <239163.rc1241457204@nixpkgs.nixlore.dev>
In-Reply-To: <239163.patch.b20823ca2132@nixpkgs.nixlore.dev>
References: <239163@nixpkgs.nixlore.dev> <239163.patch.b20823ca2132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239163#discussion_r1241457204
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -252,6 +252,8 @@ in
>            let realDevice' = escapeSystemdPath sw.realDevice;
>            in nameValuePair "mkswap-${sw.deviceName}"
>            { description = "Initialisation of swap device ${sw.device}";
> +            requires = [ "systemd-modules-load.service" ];

```suggestion
```

systemd-modules-load.service is already required by sysinit.target, so the Requires shouldn't be needed, only the After. (Nothing else in the tree sets Requires=systemd-modules-load.service.)
