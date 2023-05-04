From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu-vm: fix unescaped bash variable in shell script
Date: Thu, 04 May 2023 10:41:32 +0000
Message-ID: <229845.rc1184846657@nixpkgs.nixlore.dev>
In-Reply-To: <229845.patch.996db6d059cd@nixpkgs.nixlore.dev>
References: <229845@nixpkgs.nixlore.dev> <229845.patch.996db6d059cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229845#discussion_r1184846657
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -130,7 +130,7 @@ let
>            ${concatStringsSep " \\\n" ([ "-f qcow2" ]
>            ++ optional (cfg.useBootLoader && cfg.useDefaultFilesystems) "-F qcow2 -b ${systemImage}/nixos.qcow2"
>            ++ optional (!(cfg.useBootLoader && cfg.useDefaultFilesystems)) "-o size=${toString config.virtualisation.diskSize}M"
> -          ++ [ "$NIX_DISK_IMAGE" ])}
> +          ++ [ ''"$NIX_DISK_IMAGE"'' ])}

```suggestion
          ++ [ escapeShellArg "$NIX_DISK_IMAGE" ])}
```
