From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu-vm: fix unescaped bash variable in shell script
Date: Thu, 04 May 2023 12:43:29 +0000
Message-ID: <229845.rc1184961872@nixpkgs.nixlore.dev>
In-Reply-To: <229845.rc1184846657@nixpkgs.nixlore.dev>
References: <229845@nixpkgs.nixlore.dev> <229845.rc1184846657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229845#discussion_r1184961872
X-GitHub-Login: pitkling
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

Ah, I didn't know that `lib` contains such helper functions.

Anyway, I don't think this works. I check the definition of `escapeShellArg`. The call `escapeShellArg "$NIX_DISK_IMAGE"` would result in the string `'$NIX_DISK_IMAGE'` (notice the **single** quotes) being written into the shell script. The shell variable would then no longer expand due to these single quotes.

I quickly checked this with a local nixpkgs (note: the call of `escapeShellArg "$NIX_DISK_IMAGE"` must be within parenthesis) and indeed, this results in a disk image file with name `$NIX_DISK_IMAGE` (unexpanded) created in the current directory.

But let me know if there is a better way than the two single quotes from my commit to escape the shell variable and maintain expansion, I'm not very familiar with nixpkgs's auxiliary functions.
