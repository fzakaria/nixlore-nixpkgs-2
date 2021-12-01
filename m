From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns-admin: fix and add module
Date: Wed, 01 Dec 2021 06:21:43 +0000
Message-ID: <147714.c983327316@nixpkgs.nixlore.dev>
In-Reply-To: <147714@nixpkgs.nixlore.dev>
References: <147714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147714#issuecomment-983327316
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `SystemCallFilter` may be too strict. I'm using a MySQL database, and upon starting powerdns-admin immediately dumps core. The missing syscall is chown:

```
Dec 01 06:04:45 hostname audit[2965227]: SECCOMP auid=4294967295 uid=993 gid=990 ses=4294967295 subj=kernel pid=2965227 comm="python" exe="/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/bin/python3.9" sig=31 arch=c000003e syscall=92 compat=0 ip=0x7f56e9d1b407 code=0x80000000
```

But otherwise, great job! Thank you for doing this :heart:
