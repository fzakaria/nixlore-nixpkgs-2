From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxPython: 4.1.0 -> 4.1.1
Date: Wed, 25 Aug 2021 19:31:59 +0000
Message-ID: <135607.c905815126@nixpkgs.nixlore.dev>
In-Reply-To: <135607@nixpkgs.nixlore.dev>
References: <135607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135607#issuecomment-905815126
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked here. wxPython compiled on Ubuntu appends `$ORIGIN` to `RUNPATH`:

```
$ LC_ALL=C readelf -d wx/_core.cpython-38-x86_64-linux-gnu.so | grep RUNPATH
 0x000000000000001d (RUNPATH)            Library runpath: [$ORIGIN]
```

That is not the case of the version compile on NixOS (without the autoPatchelfHook):

```
$ LC_ALL=C readelf -d  result/lib/python3.9/site-packages/wx/_core.cpython-39-x86_64-linux-gnu.so | grep RUNPATH                                                        
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47/lib:/nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib]
```
