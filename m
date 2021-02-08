From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] zfs upgrade from 0.8.6 to 2.0.1 fails to mount cloned filesystems without reboot
Date: Mon, 08 Feb 2021 09:59:59 +0000
Message-ID: <111872.c775023786@nixpkgs.nixlore.dev>
In-Reply-To: <111872@nixpkgs.nixlore.dev>
References: <111872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111872#issuecomment-775023786
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ZFS had to be bumped because Linux was bumped to 5.10 and ZFS 0.8.6 only supports Linux 5.9. The Linux kernel version bump was necessary because 5.9 is EOL. The stable channel of the Linux kernel doesn't live that long so version bumps are common and frequent.

The Linux kernel version in 20.09 (`pkgs.linux`) is 5.4, and as I understand it, is chosen to be the latest LTS at the time of release so that it won't become end of life during the stable lifecycle. The latest version, currently linux 5.10, is also available but it's not a default configuration. Is it reasonable to require that users configuring a non-default kernel must also configure a non-default version of zfs?
 
> Regarding your problem, I think this should be reported upstream. Naively I would expect the new userspace tools to work the old kernel module.

Filed an issue with upstream: https://github.com/openzfs/zfs/issues/11581
