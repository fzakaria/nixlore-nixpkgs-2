From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan service: use powerUpCommands
Date: Fri, 01 Oct 2021 01:30:01 +0000
Message-ID: <97362.c931823249@nixpkgs.nixlore.dev>
In-Reply-To: <97362@nixpkgs.nixlore.dev>
References: <97362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97362#issuecomment-931823249
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into implementing this, and the mac option wouldn't be needed since the option in the interfaces is meant to override. And the only way how you can select interfaces is by name, which are assumed stable in newer kernels and udev/systemd releases. 

One problem that I have faced tho is that it seems you cannot enable secureon for wol with the systemd link file, the option exists but I cannot figure out how to pass the specific password to systemd, the relevant code (judging by a quick glance) doesn't give any hints how to, so maybe it's not possible (read: a bug in systemd). https://man.archlinux.org/man/systemd.link.5
