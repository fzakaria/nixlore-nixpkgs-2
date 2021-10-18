From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptsetup cannot be built statically
Date: Mon, 18 Oct 2021 13:31:25 +0000
Message-ID: <134948.c945771118@nixpkgs.nixlore.dev>
In-Reply-To: <134948@nixpkgs.nixlore.dev>
References: <134948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134948#issuecomment-945771118
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yu-re-ka/nixpkgs/commits/feature/static-cryptsetup

```
[yuka@yuyu:~/proj/nixpkgs]$ file result/bin/cryptsetup
result/bin/cryptsetup: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, not stripped

[yuka@yuyu:~/proj/nixpkgs]$ 
```

> I added a new package libdm that builts only the libdm portions of LVM2, and supports static linking, then changed cryptsetup to use this new libdm instead of the full lvm2
> The LVM2 build system always wants to build shared libraries, there is no way to disable it without patching
> And even then there is no install target for only libdm. It's really weird
