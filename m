From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname --fqdn broken when enableIPv6 = false
Date: Fri, 03 Mar 2023 20:35:14 +0000
Message-ID: <196934.c1454095320@nixpkgs.nixlore.dev>
In-Reply-To: <196934@nixpkgs.nixlore.dev>
References: <196934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196934#issuecomment-1454095320
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on nixos-unstable (without disabling IPv6), but also managed to get it working when stopping nscd.
I found https://superuser.com/a/161217 while googling around. And while [this Archlinux BBS article](https://bbs.archlinux.org/viewtopic.php?id=280658) points out a possible solution[^1], I did not find this to be working for me.

[^1]: Effectively translating to `system.nssDatabases.hosts = lib.mkOrder 200 ["files"];`
