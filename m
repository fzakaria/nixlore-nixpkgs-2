From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Operation not permitted` from prometheus.exporters.smartctl
Date: Mon, 06 Jun 2022 10:58:57 +0000
Message-ID: <176524.c1147322329@nixpkgs.nixlore.dev>
In-Reply-To: <176524@nixpkgs.nixlore.dev>
References: <176524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176524#issuecomment-1147322329
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does your resulting systemd unit look like?

```console
# systemctl cat prometheus-smartctl-exporter.service | grep DeviceAllow=
DeviceAllow=block-sd rw
DeviceAllow=block-blkext rw
DeviceAllow=char-nvme rw
```

Also default priority is 1000, so overriding it with priority 100 should work.
