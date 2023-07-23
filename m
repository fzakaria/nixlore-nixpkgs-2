From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Relate import services to zfs-import.target instead of local-fs
Date: Sun, 23 Jul 2023 17:57:29 +0000
Message-ID: <227208.c1646913023@nixpkgs.nixlore.dev>
In-Reply-To: <227208@nixpkgs.nixlore.dev>
References: <227208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227208#issuecomment-1646913023
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real solution is reviving https://github.com/openzfs/zfs/pull/4943 and making ZFS pools import based on device rediness via udev rules. [btrfs does this](https://github.com/systemd/systemd/blob/main/rules.d/64-btrfs.rules.in) pretty nicely. Basically, the device unit that a btrfs mount unit depends on doesn't become active until the btrfs pool has all its disks and is "ready".

The closed ZFS PR created a `/dev/zpool/poolname/ready` device representing the readiness of pools. A zfs import service could then just depend on that the same way mount units depend on regular device units. We could even add a `ready-degraded` device, so that you could have:

```
Wants=dev-zpool-tank-ready.device
Requires=dev-zpool-tank-ready-degraded.device
After=dev-zpool-tank-ready.device dev-zpool-tank-ready-degraded.device
```

So that it times out waiting for real readiness but outright won't start if it times out waiting for degraded readiness.

Regardless, all of this is out of scope for this PR.
