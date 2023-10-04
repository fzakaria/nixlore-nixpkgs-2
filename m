From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix RuntimeError issue when building for armv7l and riscv64
Date: Wed, 04 Oct 2023 13:50:36 +0000
Message-ID: <258373.c1746921824@nixpkgs.nixlore.dev>
In-Reply-To: <258373@nixpkgs.nixlore.dev>
References: <258373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258373#issuecomment-1746921824
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR, `systemd` still builds on `x86_64-linux` native, and I can confirm `aarch64-linux` (cross, via `x86_64-linux`) also works.

I currently see a regression in `staging` for `aarch64-linux` native in `gnutls`, but this is unrelated to this PR:

```

FAIL: test-fcntl
================

test-fcntl.c:269: assertion 'fcntl (fd, F_DUPFD_CLOEXEC, -1) == -1' failed
FAIL test-fcntl (exit status: 134)
```
