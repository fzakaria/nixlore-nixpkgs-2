From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcc: 0.24.0 -> 0.25.0; bpftrace: 0.15.0 -> 0.16.0
Date: Mon, 05 Sep 2022 06:13:10 +0000
Message-ID: <189078.c1236576656@nixpkgs.nixlore.dev>
In-Reply-To: <189078@nixpkgs.nixlore.dev>
References: <189078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189078#issuecomment-1236576656
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've never looked at linuxPackages.oci-seccomp-bpf-hook before, I'll check what changed later tonight.
> > > vendor/github.com/iovisor/gobpf/bcc/module.go:230:132: not enough arguments in call to (_C2func_bcc_func_load)
> 
> Ok so that's the same problem bpftrace 0.15.0 had, bcc changed the arguments to `bcc_func_load()` between 0.24 and 0.25. Something similar to [iovisor/bpftrace#2340 (comment)](https://github.com/iovisor/bpftrace/issues/2340#issuecomment-1227229240) can be done to keep compat or we can just convert it.
> 
> [containers/oci-seccomp-bpf-hook#100](https://github.com/containers/oci-seccomp-bpf-hook/issues/100) has been opened there I'll help a bit on it...

So should we wait a bit with the upgrade? Looks like https://github.com/iovisor/gobpf/pull/311 might have chance of being merged soon.
