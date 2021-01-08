From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: Make /tmp on ramdisk usable again
Date: Fri, 08 Jan 2021 22:53:59 +0000
Message-ID: <107497.rc554235807@nixpkgs.nixlore.dev>
In-Reply-To: <107497.rc548938208@nixpkgs.nixlore.dev>
References: <107497@nixpkgs.nixlore.dev> <107497.rc548938208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107497#discussion_r554235807
X-GitHub-Login: flokli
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

The commit message doesn't contain any reference to huge page support anymore.
