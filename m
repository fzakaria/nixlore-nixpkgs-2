From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivy: 0.36.0 -> 0.36.1
Date: Sun, 08 Jan 2023 20:27:56 +0000
Message-ID: <209730.c1374920483@nixpkgs.nixlore.dev>
In-Reply-To: <209730@nixpkgs.nixlore.dev>
References: <209730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209730#issuecomment-1374920483
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 209730` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- trivy

This is the `installCheckPhase`:
```
running install tests
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.16.7/honnef.co/go/netdb/netdb.go:700 +0x780
```
It's not immediately obvious from the diff what's causing it to access `/etc/protocols`, but the sandbox is disallowing it. Maybe one of the dependency upgrades?
