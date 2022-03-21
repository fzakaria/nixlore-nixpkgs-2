From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 14:34:54 +0000
Message-ID: <164943.rc831177940@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.2d4ebf125914@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.2d4ebf125914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r831177940
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -706,8 +706,10 @@ in
>        }
>      ];
>  
> -    system.build =
> -      { inherit bootStage1 initialRamdisk initialRamdiskSecretAppender extraUtils; };
> +    system.build = mkMerge [
> +      { inherit bootStage1 initialRamdiskSecretAppender extraUtils; }
> +      (mkIf (!config.boot.initrd.systemd.enable) { inherit initialRamdisk; })

```suggestion
      (mkIf (!config.boot.initrd.systemd.enable) { inherit initialRamdisk; }) # generated in nixos/modules/system/boot/systemd/initrd.nix
```
