From: "MalteT" <MalteT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Operation not permitted` from prometheus.exporters.smartctl
Date: Mon, 06 Jun 2022 11:21:05 +0000
Message-ID: <176524.c1147339917@nixpkgs.nixlore.dev>
In-Reply-To: <176524@nixpkgs.nixlore.dev>
References: <176524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176524#issuecomment-1147339917
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, it should work, here is the before and after (created with systemctl cat)

Stock nixpkgs:
```console
[root@faunus-ater:~]# cat /tmp/old | rg DeviceAllow=
DeviceAllow=block-blkext rw
DeviceAllow=block-sd rw
DeviceAllow=char-nvme rw
DeviceAllow=
```

With my changes:
```console
[root@faunus-ater:~]# cat /tmp/new | rg DeviceAllow=
DeviceAllow=block-blkext rw
DeviceAllow=block-sd rw
DeviceAllow=char-nvme rw
```

Evaluating `systemd.services."prometheus-smartctl-exporter".serviceConfig.DeviceAllow` results in `[ "block-blkext rw" "block-sd rw" "char-nvme rw" "" ]` for me.
