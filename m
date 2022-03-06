From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: enable enableUnifiedCgroupHierarchy
Date: Sun, 06 Mar 2022 05:27:17 +0000
Message-ID: <162866.c1059898435@nixpkgs.nixlore.dev>
In-Reply-To: <162866@nixpkgs.nixlore.dev>
References: <162866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162866#issuecomment-1059898435
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For good measure, I moved forward one of my worker nodes to this branch too, and it's running along happily with it.

----------

> Will this also be backported to 21.11?

We could backport it if there's breaking issues in 21.11, but I'm not convinced it's worth it currently.

I understand from your comment on the other issue that `k3s check-config` complains about cgroups v1, but I don't actually have any evidence that it breaks anything (and my nodes with cgroupsv1 have been fine), and I don't think `check-config` on its own is something worth backporting for.

It's also possible to get this behavior on 21.11 already I think with:

```
# The k3s module should have used mkDefault, but we can still mkForce over it I think
systemd.enableUnifiedCgroupHierarchy = mkForce true;
services.k3s.extraFlags = "--kubelet-arg=cgroup-driver=systemd"
```


What do you think? Are there issues other than the `check-config` output complaining? Do you think that's enough to merit a backport?
