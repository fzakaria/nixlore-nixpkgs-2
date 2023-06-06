From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-network not active in stage2 when `boot.initrd.network.flushBeforeStage2 = false`
Date: Tue, 06 Jun 2023 03:26:34 +0000
Message-ID: <236146.c1577842268@nixpkgs.nixlore.dev>
In-Reply-To: <236146@nixpkgs.nixlore.dev>
References: <236146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236146#issuecomment-1577842268
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When using systemd-networkd to manage network devices together with stage1 systemd, the networkd daemon doesn't survive switching to stage2 if boot.initrd.network.flushBeforeStage2 = false;.

So the daemon isn't actually supposed to survive across switch-root. It just leaves the interfaces intact when it's stopped. Then when it starts up again in stage 2 it picks back up managing things.

And your test is missing a few things.

1. It doesn't actually enable systemd stage 1.
2. `boot.initrd.systemd.network.netdevs` needs to inherit the `extra-1` netdev from `systemd.network.netdevs`.
3. It needs to include `"dummy"` in `boot.initrd.availableKernelModules`.
4. I think `check-flush.service` needs to add `wants = ["network-pre.target"];`, since that's not enabled by default.

With those changes, the test passes as expected for me.
