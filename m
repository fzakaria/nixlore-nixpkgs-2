From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] zfs upgrade from 0.8.6 to 2.0.1 fails to mount cloned filesystems without reboot
Date: Mon, 08 Feb 2021 11:50:23 +0000
Message-ID: <111872.c775089786@nixpkgs.nixlore.dev>
In-Reply-To: <111872@nixpkgs.nixlore.dev>
References: <111872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111872#issuecomment-775089786
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default kernel on the NixOS release channel is always the LTS version which, as you correctly observed is 5.4.96.  However, at the same time the stable channel of the Linux kernel is also always accessible as `linuxPackages_latest`.  Even though that's not the default configuration, users expect that the stable kernel is available and up-to-date.  It's not a good idea to leave the stable kernel hanging at some unsupported release which could potentially accumulated unfixed vulnerabilities just to not break a single out-of-tree kernel module.  So it's kind of your fault for using a filesystem that is not officially supported by Linux. (Don't get me wrong, I'm also using ZFS on all my machines)
