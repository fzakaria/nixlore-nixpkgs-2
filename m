From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boehmgc: 8.0.6 -> 8.2.2
Date: Sun, 18 Sep 2022 07:18:52 +0000
Message-ID: <189020.c1250209121@nixpkgs.nixlore.dev>
In-Reply-To: <189020@nixpkgs.nixlore.dev>
References: <189020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189020#issuecomment-1250209121
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is some funny business that is unique to Rosetta 2. The test consistently runs fine on a native `x86-64_darwin` machine, but fails sporadically on an M1 targeting Intel. (It does _sometimes_ succeed. EDIT: `aarch64-darwin` is also fine otherwise.)

```
$ ./gctest
Switched to incremental mode
Emulating dirty bits with mprotect/signals
KERN_PROTECTION_FAILURE while world is stopped
Bus error: 10
```

I can't seem to be able to attach lldb. I get `error: process exited with status -1 (Error 1)` with no further output.
