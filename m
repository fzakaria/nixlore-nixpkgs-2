From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker fails due to storage driver (ZFS with Zen Kernel)
Date: Mon, 07 Feb 2022 10:32:19 +0000
Message-ID: <158459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158459
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My system: zfs filesystem with zen kernel.
Since my last flake update (I didn't update for a few weeks), `docker.service` fails with this error:
```
level=error msg="[graphdriver] prior storage driver devicemapper failed: devicemapper: Error running deviceCreate (CreatePool) dm_task_run failed"
```
So it looks like docker is using devicemapper. If I set `virtualisation.docker.storageDriver = "zfs"`, it works properly.
Maybe this is a docker bug, but it worked before so I thought maybe first open an issue here.

### Steps To Reproduce
Steps to reproduce the behavior:
1. have zfs filesystem
2. set `virtualisation.docker.enable = true`
3. watch docker.service fail

### Notify maintainers
I'm really not sure who to ping here, as I don't really know if it might be the kernel missing something...
But for docker, I'll just ping:
@offline @tailhook @vdemeester @periklis @mikroskeem @maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.3-zen1, NixOS, 22.05 (Quokka)`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158459
