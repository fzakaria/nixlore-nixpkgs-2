From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS snapshot dir not accessible in non-root `neededForBoot` mounts
Date: Fri, 13 Sep 2024 08:12:12 +0000
Message-ID: <257505.c2348313665@nixpkgs.nixlore.dev>
In-Reply-To: <257505@nixpkgs.nixlore.dev>
References: <257505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257505#issuecomment-2348313665
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasdotsh Try with the dataset instead of the snapshot

```
sudo mount -t zfs rpool/encrypted/safe -o remount
```

I've managed to reproduce this issue with both the legacy stage1 as well as the systemd stage1

The easiest workaround for this issue is to run `mount -a -t zfs -o remount`

In my personal setup I just add it as an extra command to the `zfs-mount.service`:

```nix
systemd.services.zfs-mount = {
  serviceConfig = {
    ExecStart = [ "${lib.getExe' pkgs.util-linux "mount"} -a -t zfs -o remount" ];
  };
};
```

This works with both legacy (`mountpoint=legacy`) and native (`mountpoint=/...`) ZFS datasets that have `neededForBoot = true;`

cc @ElvishJerricco
