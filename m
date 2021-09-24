From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: enable enableUnifiedCgroupHierarchy
Date: Fri, 24 Sep 2021 02:28:28 +0000
Message-ID: <134365.r762644339@nixpkgs.nixlore.dev>
In-Reply-To: <134365@nixpkgs.nixlore.dev>
References: <134365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134365#pullrequestreview-762644339
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is an improvement, but I think there's one last detail we might need to handle.

When using the docker driver, I've needed to have:

```
--kubelet-arg="cgroup-driver=systemd"
```

For unified cgroups to work, and `cgroupfs` otherwise.

Maybe we need something like:

```
--kubelet-arg="cgroup-driver=${if config.systemd.enableUnifiedCgroupHierarchy then "systemd" else "cgroupfs"}"
```

I'm curious; does it do the right thing without that kubelet arg for the default containerd runtime? Is that only needed for docker? Or do we need it in both cases?
