From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Sun, 23 Jul 2023 21:51:47 +0000
Message-ID: <244737.c1646968178@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1646968178
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm attaching a log of my boot process, but **please note that the timestamps are highly misleading**, i.e. the order of events should be correct but the time between events is not:

[log2.txt](https://github.com/NixOS/nixpkgs/files/12140028/log2.txt)

When I compare it to the log in #245089, in which I had the same configuration but `/run/wrappers` actually did mount successfully, here's what jumps out the most for me:

1. In the boot where `/run/wrappers` was not mounted properly, the `NixOS Activation` service runs **before** `/sysroot/run/wrappers` gets unmounted.
2. In the boot where `/run/wrappers` was mounted properly, the `NixOS Activation` service runs **after** `/sysroot/run/wrappers` gets unmounted.

I'm not sure if this is the root cause, as I am out of my depth here, but maybe it helps.
