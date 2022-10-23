From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.19 binaries that use `@resources` SystemCallFilter crashing on startup due to SECCOMP failure
Date: Sun, 23 Oct 2022 22:43:29 +0000
Message-ID: <197443.c1288219219@nixpkgs.nixlore.dev>
In-Reply-To: <197443@nixpkgs.nixlore.dev>
References: <197443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197443#issuecomment-1288219219
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why the test passes, despite dnscrypt-proxy2 failing to start.

I think `dnscrypt-proxy.service` does reach `active` state briefly, and so `client.wait_for_unit("dnscrypt-proxy2")` succeeds, but then the binary crashes when it runs the Setrlimit syscall.

https://github.com/NixOS/nixpkgs/blob/f36801e4052c4b50c4d1df591d28fe9e1992a54f/nixos/tests/dnscrypt-proxy2.nix should have stronger assertions, e.g. that dnscrypt-proxy2 manages to listen on port 43 (`localPortProxy`). I've raised a PR for this: https://github.com/NixOS/nixpkgs/pull/197450.
