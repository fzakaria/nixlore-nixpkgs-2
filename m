From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] zfs upgrade from 0.8.6 to 2.0.1 fails to mount cloned filesystems without reboot
Date: Mon, 08 Feb 2021 12:14:15 +0000
Message-ID: <111872.c775103093@nixpkgs.nixlore.dev>
In-Reply-To: <111872@nixpkgs.nixlore.dev>
References: <111872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111872#issuecomment-775103093
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The default kernel on the NixOS release channel is always the LTS version which, as you correctly observed is 5.4.96. However, at the same time the stable channel of the Linux kernel is also always accessible as `linuxPackages_latest`. Even though that's not the default configuration, users expect that the stable kernel is available and up-to-date. It's not a good idea to leave the stable kernel hanging at some unsupported release which could potentially accumulated unfixed vulnerabilities just to not break a single out-of-tree kernel module. 

Definitely agreed on all points here. I'm not wanting to hold back kernel versions. If anything I propose to hold back zfs versions, or at least not bump the default zfs version. There's currently `zfs` and `zfsUnstable`. To not introduce a major version bump to 20.09's default configuration, we could have added `zfs2` and add an option that works like `boot.zfs.enableUnstable` to switch to it for configurations using the latest kernel. Not ideal, I admit.

Might as well see what upstream has to say about compatibility, and if this is a bug to be fixed upstream or a configuration to be avoided downstream.

> So it's kind of your fault for using a filesystem that is not officially supported by Linux. (Don't get me wrong, I'm also using ZFS on all my machines)

The friction between the kernel and zfs is quite unfortunate 😞
