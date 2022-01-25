From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ip vrf exec fails with BPF error
Date: Tue, 25 Jan 2022 13:42:22 +0000
Message-ID: <145673.c1021194977@nixpkgs.nixlore.dev>
In-Reply-To: <145673@nixpkgs.nixlore.dev>
References: <145673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145673#issuecomment-1021194977
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By hand I mean run 'ip vrf exec' in system shell. root user or sudo user - there is not matter.

If it works for these kinds of users, can you please share your limits.conf then?

> no of course. memlock reason will provide segmentation fault. Try to set ulimits -s 0 and run ip vrf exec.

I don't understand what you mean. Also, why `ulimit -s`? And why `0`?

You're decreasing the stack-size of your current shell to 0 which obviously results in a segfault, I suggested to increase the memlock to a higher value.

Regarding your systemd unit: considering that you're using `/usr/sbin/` which system are you on? And is `iputils` installed with Nix because it's also from `/usr/sbin`.
