From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwupd: 1.7.2 -> 1.7.6
Date: Fri, 04 Mar 2022 12:56:28 +0000
Message-ID: <161935.c1059138980@nixpkgs.nixlore.dev>
In-Reply-To: <161935@nixpkgs.nixlore.dev>
References: <161935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161935#issuecomment-1059138980
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like more changes are needed according to `fwupd.tests`:

Done. I've added `fwupd/msr.conf` to `filesInstalledToEtc`.

`nix-build -A fwupd.tests` continues to fail for other reason, however:

https://pastebin.com/9bCZ741A

Excerpt:
```
Running test: fwupd/fwupdmgr-p2p.test
Starting P2P daemon...
/nix/store/7mhpzl751n6056vjxb87z3ry1w0g6b2r-fwupd-1.7.6-installedTests/share/installed-tests/fwupd/fwupdmgr-p2p.sh: line 13: /usr/libexec/fwupd/fwupd: No such file or directory
Executing: fwupd/fwupdmgr-p2p.test
Executing: fwupd/fwupdmgr-p2p.test
Executing: fwupd/fwupdmgr-p2p.test
```

Sadly, `fwupd` is not installed to `bin`, so we'll have to replace fwupdmgr-p2p.sh: in nix.
