From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmitool: 1.8.18 -> 1.8.19
Date: Tue, 06 Dec 2022 04:32:48 +0000
Message-ID: <201171.c1338738066@nixpkgs.nixlore.dev>
In-Reply-To: <201171@nixpkgs.nixlore.dev>
References: <201171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201171#issuecomment-1338738066
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting an error trying to use the new version: `IANA PEN registry open failed: No such file or directory`
Looks like it looks in these two places:
```
openat(AT_FDCWD, "/root/.local/usr/share/misc/enterprise-numbers", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/xi0xpcb1mxfj5rc07r15br2hww1fkfh5-ipmitool-1.8.19/share/misc/enterprise-numbers", O_RDONLY) = -1 ENOENT (No such file or directory)
```
Missing dependency perhaps? I'm not sure how to fix it.
