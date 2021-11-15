From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] kubernetes: 1.21.1 -> 1.21.6
Date: Mon, 15 Nov 2021 16:07:30 +0000
Message-ID: <144384.c969063192@nixpkgs.nixlore.dev>
In-Reply-To: <144384@nixpkgs.nixlore.dev>
References: <144384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144384#issuecomment-969063192
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade broke the `coredns` pods for me.  I think I finally ran into the "Pod stuck in ContainerCreating: Unit ...slice already exists # 102676" kubernetes bug.  According to the nixos tests for kuberetes, I should've hit it sooner, but it never affected my live cluster for some reason.  Also, the bug manifested in a more silent way for me.

### Workaround

The workaround we made in the nixos tests earlier this year worked in my live cluster:

```
                kubelet.extraOpts = ''\
                  --cgroups-per-qos=false \
                  --enforce-node-allocatable="" \
                '';
```

### Symptoms (upgrading 1.21.1 -> 1.21.2):

Upgrading to 1.21.2 as an intermediate step just causes exactly the error described in the Kubernetes thread.

### Symptoms (upgrading 1.21.1 -> 1.21.6):

Upgrading to 1.21.6 (i.e. this PR) caused a weirder failure: the `coredns` pods would get SIGTERM'd after a while.  Sometimes they would run for a few seconds and sometimes they would run for a few minutes.  They'd serve some requests according to the logs, and then they'd report `[INFO] SIGTERM: Shutting down servers then terminating coredns` with no further details.  I couldn't find any indication in any of the systemd logs as to what exactly was killing the pods.

None of my other pods seemed affected, and I speculate that the `coredns` pods were the only ones setting CPU limits in their config, but I haven't checked this.

Anyway, the workaround worked for me.  I'm keeping my fingers crossed that this will be fixed in 1.22.
