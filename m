From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cyclone-scheme: include binutils and libck
Date: Fri, 13 Nov 2020 15:39:29 +0000
Message-ID: <103700.c726834171@nixpkgs.nixlore.dev>
In-Reply-To: <103700@nixpkgs.nixlore.dev>
References: <103700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103700#issuecomment-726834171
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried it on macOS. That's unusual, it fails to find the `libck` library despite it being in the derivation. Curiously, this is the only package in the entirely of Nixpkgs that uses `libck` as well. I'll see if I'm able to link against `libck` in a test derivation.

```
$ nix build -f . cyclone-scheme && ./result/bin/cyclone test.scm
[2 built, 0.0 MiB DL]
ld: warning: passed two min versions (10.15.0, 10.12) for platform macOS. Using 10.12.
ld: library not found for -lck
clang-9: error: linker command failed with exit code 1 (use -v to see invocation)
```
