From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Mon, 22 Nov 2021 12:50:27 +0000
Message-ID: <125948.c975489831@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-975489831
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Working on this made me think it would make sense for a script that gets invoked before qemu to not only emit warnings but actually determine with which `-cpu` setting qemu gets invoked. For builds outside a VM the supported instruction has an impact on the output anyways, and `-max` already makes a machine-dependent determination of the emulated CPU based on the host CPU. If we made that determination ourselves we could
> * write to the log what CPU was emulated,
> * account for other factors, like access to `/dev/kvm` and
> * tell qemu more specifically what to emulate.
>
> The XML for describing CPUs and `host-model` concept from libvirt (as seen in [this presentation]( https://events19.linuxfoundation.org/wp-content/uploads/2017/12/Kashyap-Chamarthy_Effective-Virtual-CPU-Configuration-OSS-EU2018.pdf) look interesting for that.

I think qemu-kvm originates from Fedora (they certainly also add it).
Maybe it would be worth looking into if they do anything like this?

One of the purposes of qemu-kvm is compatibility with other
distributions that provide it, so I'd be hesitant to change it too much
from what those other distros do.
