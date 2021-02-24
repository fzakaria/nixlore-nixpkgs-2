From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s doesn't work with unified cgroups and the docker runtime
Date: Wed, 24 Feb 2021 08:36:46 +0000
Message-ID: <111835.c784905827@nixpkgs.nixlore.dev>
In-Reply-To: <111835@nixpkgs.nixlore.dev>
References: <111835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111835#issuecomment-784905827
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For k3s, the v1.20.4+k3s1 release includes unified cgroups support. It fixes my use of k3s, though I also had to set a flag in the nixos module (`--kubelet-arg="cgroup-driver=systemd"` to make docker+kubelet match).

I've opened up a PR to bump the package (#114215), and I'll make a separate PR to fix the nixos module to pass that arg.
I think those two changes together should fix this issue.

It sounds like there's other work to be done for other ways of running kubernetes on nixos too, but I think we should open separate issues for those to avoid conflating too many issues at once.
