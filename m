From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix lxd support with ubuntu patches
Date: Fri, 23 Apr 2021 14:14:33 +0000
Message-ID: <120342.c825688689@nixpkgs.nixlore.dev>
In-Reply-To: <120342@nixpkgs.nixlore.dev>
References: <120342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120342#issuecomment-825688689
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also some services are hitting

```
Apr 23 14:03:09 nixos systemd[1]: nscd.service: Attaching egress BPF program to cgroup /sys/fs/cgroup/unified/system.slice/nscd.service failed: Invalid argument
```

This is likely because systemd collects infos about the traffic used per service with the BPF script.

I haven't found the right patch yet to disable this in containers, but it seems to softfail so it's not  a big deal.
