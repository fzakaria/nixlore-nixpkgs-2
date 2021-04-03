From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atom: cannot exec /usr/bin/wget
Date: Sat, 03 Apr 2021 14:24:40 +0000
Message-ID: <117954.c812872300@nixpkgs.nixlore.dev>
In-Reply-To: <117954@nixpkgs.nixlore.dev>
References: <117954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117954#issuecomment-812872300
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I tried to reproduce the issue:
```bash
ymatsiuk in nixps in nixpkgs on  master ❯ strace -o /tmp/atom -f ./result/bin/atom
strace: decode_nlattr: [xlat 0x515800, dflt "AF_???", decoders 0x7ffcc9f16aa0] size is zero (going to pass nla_type as decoder argument), but opaque data (0x7ffcc9f16b60) is not - will be ignored
...
# Killing atom with 2GB file
ymatsiuk in nixps in nixpkgs on  master took 10s ❯ grep -i wget /tmp/atom
ymatsiuk in nixps in nixpkgs on  master ❯ which wget
wget not found
```

In my case it shows this pop-up:

![](https://i.imgur.com/Vp0VPbP.png)
