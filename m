From: "mped-oticon" <mped-oticon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove KVM assumption
Date: Thu, 04 May 2023 12:07:02 +0000
Message-ID: <229361.c1534658487@nixpkgs.nixlore.dev>
In-Reply-To: <229361@nixpkgs.nixlore.dev>
References: <229361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229361#issuecomment-1534658487
X-GitHub-Login: mped-oticon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] the qemu package includes emulators for all targets, while the qemu_kvm package only includes an emulator for the hostPlatform and does work without kvm despite its naming

Thanks, good to know!


> people run into timeouts when running NixOS tests and the likes without KVM (exactly because it did a fallback to emulation instead of KVM it was very hard to debug why this test fails on one machine but succeeds on the other!).

I can appreciate that from own experience too, but that can be attributable to many things beyond KVM: Machine speed, contention. Generally, setting a hard time-deadline for something that is not real-time will always fail in some corner cases. A better approach would be to set the deadline based on machine speed -- otherwise who is to say that my cloud vCPU or random-old-machine won't violate the timeout.
So I don't find that to be an argument for *insisting on KVM*.

Best of both worlds:

- We use qemu_kvm, for its smaller closure size etc. QEMU falls back to TCG if KVM is unavailable. (qemu_kvm is quite a poor name; qemu_small_host might be better and wouldn't cause a collision with established terminology, thus preventing my assumption).
- Nix C++ has its dynamic detection of KVM capability. Good.
- nixpkgs drops its insistance of KVM. If KVM not found, large warning is printed (to make it discoverable) and test deadlines are multipled by 10x (or better: based on some performance measurement).

I'd be happy to contribute towards this. How do you feel about this?
