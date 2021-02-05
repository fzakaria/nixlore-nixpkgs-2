From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] zfs upgrade from 0.8.6 to 2.0.1 fails to mount cloned filesystems without reboot
Date: Fri, 05 Feb 2021 11:40:14 +0000
Message-ID: <111872.c773981526@nixpkgs.nixlore.dev>
In-Reply-To: <111872@nixpkgs.nixlore.dev>
References: <111872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111872#issuecomment-773981526
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZFS had to be bumped because Linux was bumped to 5.10 and ZFS 0.8.6 only supports Linux 5.9.  The Linux kernel version bump was necessary because 5.9 is EOL.  The stable channel of the Linux kernel doesn't live that long so version bumps are common and frequent.

Regarding your problem, I think this should be reported upstream.  Naively I would expect the new userspace tools to work the old kernel module.
