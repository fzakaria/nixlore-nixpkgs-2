From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 91: busybox-1.31.1: 1 advisory [8.1]
Date: Fri, 07 Aug 2020 14:14:54 +0000
Message-ID: <94722.c670538738@nixpkgs.nixlore.dev>
In-Reply-To: <94722@nixpkgs.nixlore.dev>
References: <94722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94722#issuecomment-670538738
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this by running the example from [the ubuntu bug report](https://bugs.launchpad.net/ubuntu/+source/busybox/+bug/1879533):

```
~> nix-shell -p busybox

[nix-shell:~]$ busybox wget https://untrusted-root.badssl.com/
Connecting to untrusted-root.badssl.com (104.154.89.105:443)
wget: note: TLS certificate validation not implemented
saving to 'index.html'
index.html           100% |*************************************************************|   600  0:00:00 ETA
'index.html' saved
```

As shown, we do get a warning in the default configuration.
