From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: Make /tmp on ramdisk usable again
Date: Sat, 26 Dec 2020 03:37:11 +0000
Message-ID: <107497.rc548938208@nixpkgs.nixlore.dev>
In-Reply-To: <107497.patch.56d7e7492cbf@nixpkgs.nixlore.dev>
References: <107497@nixpkgs.nixlore.dev> <107497.patch.56d7e7492cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107497#discussion_r548938208
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -30,7 +30,13 @@ with lib;
> [...]
>    config = {
>  
> -    systemd.additionalUpstreamSystemUnits = optional config.boot.tmpOnTmpfs "tmp.mount";
> +    systemd.mounts = mkIf config.boot.tmpOnTmpfs [
> +      {
> +        what = "tmpfs";
> +        where = "/tmp";
> +        mountConfig.Options = [ "mode=1777" "strictatime" "rw" "nosuid" "nodev" "size=50%" ];

The commit log seems to need to be adjusted as there is no huge page support here.  This seems to have been forgotten to be reworked when changing the commit.
