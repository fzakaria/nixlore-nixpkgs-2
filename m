From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Sat, 26 Dec 2020 19:20:33 +0000
Message-ID: <98915.c751387547@nixpkgs.nixlore.dev>
In-Reply-To: <98915@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#issuecomment-751387547
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the cherry-pick to `cpython-headers-cross`.

~~This reproducibly breaks the test of `libuv` (on x86_64-linux), which is a dependency of cmake:~~

```
not ok 72 - fs_fstat
# exit code 134
# Output from process `fs_fstat`:
# Assertion failed in test/test-fs.c on line 1389: s->st_dev == (uint64_t) t.st_dev
```

`pkgs.pkgsCross.raspberryPi.libuv` builds, however.

Edit: Ouch, ignore that. Apparently, this seems to be have been a bitflip.
