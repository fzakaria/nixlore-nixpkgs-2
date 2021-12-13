From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ip vrf exec fails with BPF error
Date: Mon, 13 Dec 2021 21:56:06 +0000
Message-ID: <145673.c992945519@nixpkgs.nixlore.dev>
In-Reply-To: <145673@nixpkgs.nixlore.dev>
References: <145673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145673#issuecomment-992945519
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually had similar issues when I moved to a 5.x Kernel a while ago, it was clarified by the kernel developers that this is expected behavior: https://lore.kernel.org/netdev/2583bdb7-f9ea-3b7b-1c09-a273d3229b45@gmail.com/

> > I can work around the issue by using `ip vrf exec`. However I get the
> > following error (unless I run `ulimit -l 2048`):
> > 
> > ```
> > Failed to load BPF prog: 'Operation not permitted'
> > ```
>
> 'ip vrf exec' loads a bpf program and that requires locked memory, so
> yes, you need to increase it.
