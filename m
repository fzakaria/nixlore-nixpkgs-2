From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos test driver: Test are failing when busybox is installed
Date: Tue, 11 Jul 2023 21:53:20 +0000
Message-ID: <241938.c1631559420@nixpkgs.nixlore.dev>
In-Reply-To: <241938@nixpkgs.nixlore.dev>
References: <241938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241938#issuecomment-1631559420
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yeah, but that would introduce a stronger coupling between the test-driver and the VM.
Using `/run/current-system/sw/base64` is equally unreliable, because some VMs could have `busybox` added to the system path, in which case we could still end up with the wrong `base64` there.

Using the actual store path would completely avoid these issues, but it would also mean that the test-driver needs to have a lot more information about the VM it runs.

I also have a personal use-case where I use the test-driver with non-NixOS VMs, which would not be possible anymore if we tie it more closely to NixOS. This is not an argument against such coupling in and of itself, and I can always adapt by carrying my own patches or fork, but there might be other such uses around.
