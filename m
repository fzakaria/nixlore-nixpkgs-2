From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pypy,_pypy3:_7.3.1_=E2=86=92_7.3.2?=
Date: Fri, 05 Feb 2021 17:59:00 +0000
Message-ID: <104150.c774191096@nixpkgs.nixlore.dev>
In-Reply-To: <104150@nixpkgs.nixlore.dev>
References: <104150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104150#issuecomment-774191096
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into something similar so I thought I'd comment:

> assert libc_name is not None, "Cannot find C library, ctypes.util.find_library('c') returned None"

Apple removed the /usr/lib/libc.dylib from disk on macOS Big Sur and only has it available in the linker cache now.
The API calls still work, but things that actually look for the file do not.

This was the patch that fixed it for Python: https://bugs.python.org/issue41100
It is already merged and available in nix: https://github.com/NixOS/nixpkgs/pull/107453

Seems possibly related?
