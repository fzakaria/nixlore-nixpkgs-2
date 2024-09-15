From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS snapshot dir not accessible in non-root `neededForBoot` mounts
Date: Sun, 15 Sep 2024 08:31:58 +0000
Message-ID: <257505.c2351464069@nixpkgs.nixlore.dev>
In-Reply-To: <257505@nixpkgs.nixlore.dev>
References: <257505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257505#issuecomment-2351464069
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some further testing and my previous setting led to my system being broken in some weird ways, the easiest workaround I have found is to set the `mountpoint` on all my datasets:

```
$ zfs set -u mountpoint=/ rpool/root
```

The `-u` flag means it'll update the `mountpoint` without unmounting/mounting anything which allows you to do it on an online system

Then instead I use this snippet:

```nix
systemd.services.zfs-mount = {
  serviceConfig = {
    ExecStart = [ "${config.boot.zfs.package}/sbin/zfs mount -a -o remount" ];
  };
};
```

All my ZFS datasets are marked as `neededForBoot`, so I'm not sure if this will cause issues if you also have non-legacy ZFS datasets that aren't needed for boot
