From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxc-container: enable udev-trigger for nested containers
Date: Thu, 12 Oct 2023 19:09:47 +0000
Message-ID: <260589.c1760223034@nixpkgs.nixlore.dev>
In-Reply-To: <260589@nixpkgs.nixlore.dev>
References: <260589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260589#issuecomment-1760223034
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a source you can link to for this?

Not really, it took some digging to figure out what the issue is. [This post](https://discuss.linuxcontainers.org/t/systemd-udev-trigger-fails-and-systemd-networkd-doesnt-work-when-using-systemd-247-in-a-container/9956) may have been what triggered me to investigate this specific service as the fix.

If you look at [this comment](https://github.com/NixOS/nixpkgs/pull/255116#issuecomment-1737438575) from the previous iteration, it has a bit more information. What happens is that systemd-networkd is unable to locate the network or link files, causing the interface to fail to configure. Why? I can't say, but starting `systemd-udev-trigger` resolves the issue.
