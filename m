From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kubo: unmount on stop
Date: Fri, 03 Feb 2023 17:27:48 +0000
Message-ID: <213816.rc1096063004@nixpkgs.nixlore.dev>
In-Reply-To: <213816.patch.6086d8577737@nixpkgs.nixlore.dev>
References: <213816@nixpkgs.nixlore.dev> <213816.patch.6086d8577737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213816#discussion_r1096063004
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -278,6 +278,11 @@ in
>              } \
>            | ipfs --offline config replace -
>        '';
> +      postStop = mkIf cfg.autoMount ''
> +        # After an unclean shutdown the fuse mounts at ${cfg.ipnsMountDir} and ${cfg.ipfsMountDir} are locked
> +        umount ${cfg.ipnsMountDir} || true
> +        umount ${cfg.ipfsMountDir} || true

```suggestion
        umount --quiet '${cfg.ipnsMountDir}' || true
        umount --quiet '${cfg.ipfsMountDir}' || true
```
I suggest adding `--quiet` to suppress "not mounted" error messages and to add quotes in case the paths contain spaces or other weird characters.
