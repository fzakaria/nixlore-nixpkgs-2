From: "chiefnoah" <chiefnoah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs after shutdown/restart
Date: Thu, 30 May 2024 13:54:47 +0000
Message-ID: <249388.c2139612395@nixpkgs.nixlore.dev>
In-Reply-To: <249388@nixpkgs.nixlore.dev>
References: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388#issuecomment-2139612395
X-GitHub-Login: chiefnoah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I blacklist the `amdgpu` kernel module at boot and do nothing else the problem goes away, suggesting that this is a bug in the `amdgpu` driver in the kernel. I'm on a mostly stable Nixos 23.11 system with the latest stable kernel for that channel:

```shell
$ uname -a
Linux odin 6.1.91 #1-NixOS SMP PREEMPT_DYNAMIC Fri May 17 09:56:25 UTC 2024 x86_64 GNU/Linux
```

I'll attempt downgrading to the last point release (`6.1.90`) and report back. It looks like [the latest 6.1 kernel has a couple of patches to the amdgpu driver](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/diff/?id=v6.1.92&id2=v6.1.91&dt=2) that might be relevant.
