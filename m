From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lf: 14 -> 15
Date: Sun, 26 Jul 2020 09:32:08 +0000
Message-ID: <93895.r455347987@nixpkgs.nixlore.dev>
In-Reply-To: <93895@nixpkgs.nixlore.dev>
References: <93895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93895#pullrequestreview-455347987
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 93895` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- lf

Binary works as expected.

BTW. not sure if this is worthwhile reporting upstream, but `lf` will segfault when `/etc/passwd` is not readable (e.g. in a sandbox):
```
$ wrapit `realpath results/lf/bin/lf`
2020/07/26 09:30:24 user: user: lookup userid 1000: no such file or directory
panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x48 pc=0x57ad2a]

goroutine 1 [running]:
main.init.3()
	/build/source/os.go:72 +0x7da
```

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
