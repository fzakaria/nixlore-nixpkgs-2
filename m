From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: add kernel module msr
Date: Wed, 17 Nov 2021 21:27:57 +0000
Message-ID: <146422.rc751649735@nixpkgs.nixlore.dev>
In-Reply-To: <146422.patch.47f638403e3d@nixpkgs.nixlore.dev>
References: <146422@nixpkgs.nixlore.dev> <146422.patch.47f638403e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146422#discussion_r751649735
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -51,14 +51,20 @@ with lib;
> [...]
>          ExecStartPre = "${cfg.package}/bin/xmrig --config=${configFile} --dry-run";
>          ExecStart = "${cfg.package}/bin/xmrig --config=${configFile}";
> -        DynamicUser = true;
> +        # https://xmrig.com/docs/miner/randomx-optimization-guide/msr
> +        # If you use recent XMRig with root privileges (Linux) or admin
> +        # privileges (Windows) the miner configure all MSR registers
> +        # automatically.
> +        DynamicUser = false;

Either remove this or:

```suggestion
        DynamicUser = lib.mkDefault false;
```

Otherwise if someone tries to overwrite this they will receive an error.
