From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix startup by setting systemd as cgroup driver
Date: Tue, 02 Feb 2021 12:01:58 +0000
Message-ID: <111590.c771587597@nixpkgs.nixlore.dev>
In-Reply-To: <111590@nixpkgs.nixlore.dev>
References: <111590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111590#issuecomment-771587597
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like the right fix because it also improves stability according to the docs, but does require instructions in the release notes, because of the following:
> 
> > Changing the cgroup driver of a Node that has joined a cluster is strongly not recommended.
> > If the kubelet has created Pods using the semantics of one cgroup driver, changing the container runtime to another cgroup driver can cause errors when trying to re-create the Pod sandbox for such existing Pods. Restarting the kubelet may not solve such errors.
> 
> > If you have automation that makes it feasible, replace the node with another using the updated configuration, or reinstall it using automation.
> 
> -- [kubernetes.io/docs/setup/production-environment/container-runtimes/#cgroup-drivers](https://kubernetes.io/docs/setup/production-environment/container-runtimes/#cgroup-drivers)

Not sure when I get back to this. When somebody else beat me to write the release notes I will cherry-pick from there.
