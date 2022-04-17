From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Installer tests for systemd stage 1
Date: Sun, 17 Apr 2022 21:34:46 +0000
Message-ID: <169113.c1100952878@nixpkgs.nixlore.dev>
In-Reply-To: <169113@nixpkgs.nixlore.dev>
References: <169113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169113#issuecomment-1100952878
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and I'm not sure if `echo c > /proc/sysrq-trigger` is the best thing to do in the `panic-on-fail` service.

And finally, the LVM test doesn't work because `boot.initrd.services.lvm.enable` is not enabled by default. Same with `swraid`, though that one appears to fail later anyway. My opinion is that those should be enabled by default so that a person can switch to systemd in stage 1 with zero churn if they currently use mdraid or LVM.
