From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: fix start cgroup-network-helper.sh
Date: Sun, 19 Mar 2023 18:09:38 +0000
Message-ID: <218749.c1475350360@nixpkgs.nixlore.dev>
In-Reply-To: <218749@nixpkgs.nixlore.dev>
References: <218749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218749#issuecomment-1475350360
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on production:

```
mars 19 19:07:23 staging-infra cgroup-network[1147852]: running: exec /nix/store/605i25kkfx8n5872dv9iw7zifgnqnk85-netdata-1.38.1/libexec/netdata/plugins.d/cgroup-network-helper.sh --cgroup '/sys/fs/cgroup/system.slice/systemd-udevd.service/udev'
mars 19 19:07:23 staging-infra cgroup-network[1147852]: child pid 1147853 exited with code 1.
mars 19 19:07:23 staging-infra cgroup-network[1147852]: there are no double-linked host interfaces available.
```

I am still seeing somewhat of an error, but seems unrelated to this PR:
```
root@staging-infra:~/ > /nix/store/605i25kkfx8n5872dv9iw7zifgnqnk85-netdata-1.38.1/libexec/netdata/plugins.d/cgroup-network-helper.sh --cgroup /sys/fs/cgroup/system.slice/systemd-udevd.service/udev
2023-03-19 19:09:04: .cgroup-network-helper.sh-wrapped: INFO: searching for network interfaces of cgroup '/sys/fs/cgroup/system.slice/systemd-udevd.service/udev'
```

I have no cgroup to monitor probably, so good to me.
