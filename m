From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add ssh-agent socket support in programs.ssh.startAgent
Date: Fri, 24 May 2024 06:01:33 +0000
Message-ID: <169155.c2128605552@nixpkgs.nixlore.dev>
In-Reply-To: <169155@nixpkgs.nixlore.dev>
References: <169155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169155#issuecomment-2128605552
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this actually work?

Apparently the upstream OpenSSH does not have any systemd support at all, and features like systemd service state notifications and socket activation support are added in distro-specific patches (e.g., see https://salsa.debian.org/ssh-team/openssh/-/tree/master/debian/patches, in particular [`systemd-readiness.patch`](https://salsa.debian.org/ssh-team/openssh/-/blob/master/debian/patches/systemd-readiness.patch) and [`systemd-socket-activation.patch`](https://salsa.debian.org/ssh-team/openssh/-/blob/master/debian/patches/systemd-socket-activation.patch)).  However, I don't see any patches like that in [the Nixpkgs package for OpenSSH](https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/networking/openssh).

Also the `systemd-socket-activation.patch` mentioned above handles socket activation only for `sshd` and does not make any changes to `ssh-agent`.  There was [an attempt to add socket activation to `ssh-agent`](https://lists.mindrot.org/pipermail/openssh-unix-dev/2023-June/040812.html), but the patch was rejected by the OpenSSH upstream due to the `libsystemd` licensing.  Some other patches can be found in https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1068416, but they had not been accepted in Debian yet.

So it looks like adding the systemd socket activation support to the NixOS module for OpenSSH won't work until the corresponding code is added to the actual `openssh` package.
