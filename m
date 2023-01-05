From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package k3s-killall.sh script
Date: Thu, 05 Jan 2023 11:04:03 +0000
Message-ID: <98090.c1372074463@nixpkgs.nixlore.dev>
In-Reply-To: <98090@nixpkgs.nixlore.dev>
References: <98090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98090#issuecomment-1372074463
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A partial workaround is to change k3s' service configuration to use `KillMode=mixed` as suggested here: https://github.com/k3s-io/k3s/issues/2400#issuecomment-711065914

```nix
systemd.services.k3s.serviceConfig.KillMode = mkForce "mixed";
```

Running `k3s-killall.sh` is still required + even after running it I still find a ton of active containerd units:

```bash
systemctl list-units|grep -i containerd
  cri-containerd-a65c2668f36e2a1eaf27f86440d3fcbede3c408ce7148b735f0818d670c3e6ff.scope
loaded active running   libcontainer container a65c2668f36e2a1eaf27f86440d3fcbede3c408ce7148b735f0818d670c3e6ff
cri-containerd-a6e5c4e8e0bce2088b59d26967031733b029e82fa6a168ed55e4add8a72c3555.scope
...
```

These remaining using can be easily because the processes have been properly killed by systemd, e.g. with `systemctl list-units|grep -i cri-containerd-|awk '{print $1}'|grep -v ●|xargs -r -P 10 -I {} bash -c "echo systemctl stop {}; systemctl stop {};"`
