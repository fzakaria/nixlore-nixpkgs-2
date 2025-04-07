From: "danielgafni" <danielgafni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartctl_exporter ignores nvme devices by default
Date: Mon, 07 Apr 2025 09:14:38 +0000
Message-ID: <210041.c2782625957@nixpkgs.nixlore.dev>
In-Reply-To: <210041@nixpkgs.nixlore.dev>
References: <210041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210041#issuecomment-2782625957
X-GitHub-Login: danielgafni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there is a `smartctl-exporter` user/group mentioned in the systemd service definition:

```shell
cat /nix/store/81c73ijjdfqgm0iy321rfskrbcd00k80-unit-prometheus-smartctl-exporter.service/prometheus-smartctl-exporter.service | grep smartctl-exporter
Group=smartctl-exporter
SupplementaryGroups=smartctl-exporter-access
User=smartctl-exporter
```

However, it's not in my `/etc/passwd`: 

```shell
nixos on  master [≡] via 
› cut -d: -f1 /etc/passwd | grep smartctl

```

Not sure what's going on here.... it's really weird, I'd expect NixOS to automatically create this user (like it does for `node-exporter`). This seems like a bug?

P.S. ~~Also, why the hell is the `systemd` service not failing... This is such a footgun~~ this has been explained below
