From: "Gonzih" <Gonzih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since systemd-251.3 mdadm doesn't start at boot time
Date: Sun, 15 Jan 2023 20:03:10 +0000
Message-ID: <196800.c1383238495@nixpkgs.nixlore.dev>
In-Reply-To: <196800@nixpkgs.nixlore.dev>
References: <196800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196800#issuecomment-1383238495
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Config example of using `LABEL` for mdadm config:

```
  boot.initrd.services.swraid.enable = true;
  boot.initrd.services.swraid.mdadmConf =
    "ARRAY /dev/md0 metadata=1.2 name=partitionlabel LABEL=partitionlabel";
  boot.initrd.luks.devices."devicename" = {
    device = "/dev/disk/by-id/md-name-partitionlabel";
  }
```

Though I will leave this here in case anyone needs more details.
