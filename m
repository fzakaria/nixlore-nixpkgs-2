From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: Make /tmp on ramdisk usable again
Date: Thu, 24 Dec 2020 01:34:49 +0000
Message-ID: <107497.rc548343271@nixpkgs.nixlore.dev>
In-Reply-To: <107497.patch.56d7e7492cbf@nixpkgs.nixlore.dev>
References: <107497@nixpkgs.nixlore.dev> <107497.patch.56d7e7492cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107497#discussion_r548343271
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
> +        mountConfig.Options = [ "mode=1777" "strictatime" "rw" "nosuid" "nodev" "size=50%" "huge=within_size" ];

Can the `huge=within_size` be in a separate commit at least? It feels like a performance optimization that should be done on top of a fix (as in, if it causes regressions, I want to be able to revert it separately).

I'd even argue and say this is something very special that users should probably set on their own (or why is it not a default in general?)
