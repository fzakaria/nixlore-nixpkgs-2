From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.19 binaries that use `@resources` SystemCallFilter crashing on startup due to SECCOMP failure
Date: Mon, 24 Oct 2022 11:21:23 +0000
Message-ID: <197443.c1288887376@nixpkgs.nixlore.dev>
In-Reply-To: <197443@nixpkgs.nixlore.dev>
References: <197443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197443#issuecomment-1288887376
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's probably introduced in Go 1.19 because I didn't find significant changes on systemd side. We'd expect this kind of issues popping out in the near future.

Confirmed. Changing dnscrypt2-proxy to use Go 1.18 fixes this (but allowing `@resources` syscalls is the better fix, as MidAutumnMoon has proposed).

https://github.com/golang/go/commit/8427429c592588af8c49522c76b3e0e0e335d270 introduces the setrlimit syscall in an init function (matching the stack trace), released in Go 1.19.

This issue should be closed once the following are merged:

* https://github.com/NixOS/nixpkgs/pull/197476
* https://github.com/NixOS/nixpkgs/pull/197473
* https://github.com/NixOS/nixpkgs/pull/197379
* https://github.com/NixOS/nixpkgs/pull/197472
