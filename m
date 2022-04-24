From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Systemd shutdown ramfs fixup
Date: Sun, 24 Apr 2022 19:15:23 +0000
Message-ID: <170123.rc857167593@nixpkgs.nixlore.dev>
In-Reply-To: <170123.rc857167372@nixpkgs.nixlore.dev>
References: <170123@nixpkgs.nixlore.dev> <170123.rc857167372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170123#discussion_r857167593
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/shutdown.nix b/nixos/modules/system/boot/systemd/shutdown.nix
> @@ -1,31 +1,57 @@
> [...]
> -  options.boot.systemd.shutdown = {
> +  options.systemd.shutdownRamfs = {
>      enable = lib.mkEnableOption "pivoting back to an initramfs for shutdown" // { default = true; };
> +    contents = lib.mkOption {
> +      description = "Set of files that have to be linked into the shutdown ramfs";
> +      example = lib.literalExpression ''
> +        {
> +          "/lib/systemd/system-shutdown/zpool-export".source = writeShellScript "zpool" "exec ''${zfs}/bin/zpool export -a"

Hm? `writeShellScript` only takes two arguments.
