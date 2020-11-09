From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: Service starts up before network; and doesn't shutdown properly
Date: Mon, 09 Nov 2020 18:25:12 +0000
Message-ID: <103158.c724190916@nixpkgs.nixlore.dev>
In-Reply-To: <103158@nixpkgs.nixlore.dev>
References: <103158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103158#issuecomment-724190916
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd.service.k3s` was most likely copied from [rancher/k3s/k3s.service](https://github.com/rancher/k3s/blob/86d2e2a5f88b72f1834e219463577604efd1771c/k3s.service#L11) and because `control-group` is the default (according to [docs](https://www.freedesktop.org/software/systemd/man/systemd.kill.html#KillMode=)) I believe it's there for a reason.
I still gave it a shot: defined my own `k3s_custom` service using `control-group`. Instead of `systemd-shutdown` complaining about `containerd-shim` this gives us the standard systemd 1m30s timeout countdown.

I'll make a PR with the network part for 1 as that does work.
