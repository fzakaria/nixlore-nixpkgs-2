From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 91: busybox-1.31.1: 1 advisory [8.1]
Date: Sun, 09 Aug 2020 12:56:55 +0000
Message-ID: <94722.c671048916@nixpkgs.nixlore.dev>
In-Reply-To: <94722@nixpkgs.nixlore.dev>
References: <94722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94722#issuecomment-671048916
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On closer inspection, we are vulnerable even in the default configuration. Busybox will first try to connect using the `openssl` binary, but if it is unavailable it will use internal tls code instead. A warning is only printed if the internal tls code is used, while the `openssl` binary will accept invalid certificates without any warnings. How to reproduce:

```
~> nix-shell -p busybox openssl

[nix-shell:~]$ busybox wget https://untrusted-root.badssl.com/
Connecting to untrusted-root.badssl.com (104.154.89.105:443)
saving to 'index.html'
index.html           100% |****************************************************************************************|   600  0:00:00 ETA
'index.html' saved
```

I will try to crate a PR with the patch.
