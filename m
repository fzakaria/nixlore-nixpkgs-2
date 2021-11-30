From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Tue, 30 Nov 2021 17:23:47 +0000
Message-ID: <141596.c982852949@nixpkgs.nixlore.dev>
In-Reply-To: <141596@nixpkgs.nixlore.dev>
References: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596#issuecomment-982852949
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into (I'm assuming) the same issue.

In my case what triggered it was `/dev/kvm` not being world read-writable, not by nested virtualization.

For now a change to the `-cpu` flag got merged to work around the issue and will also be backported to `21.11` and `21.05`.

I was able to verify that `qemu 6.2.0` will fix this properly in my case using the open PR for `rc1` (#146526).

Maybe someone who ran into this because of nested virtualization can verify that my assumption is correct and qemu 6.2 fixes it in that case as well (even without the already merged change to `-cpu max`).
