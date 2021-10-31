From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python rounds down atime_ns and mtime_ns to the nearest microsecond on macOS
Date: Sun, 31 Oct 2021 16:53:56 +0000
Message-ID: <143987.c955749038@nixpkgs.nixlore.dev>
In-Reply-To: <143987@nixpkgs.nixlore.dev>
References: <143987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143987#issuecomment-955749038
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is because `x86_64-darwin` currently builds against the macOS 10.12 SDK [1], which does not have available the `futimens` and `utimensat` functions [2] that `os.utime()` needs [3] to set the time with nanosecond resolution. If not present, it falls back to microsecond resolution.

1: https://github.com/NixOS/nixpkgs/issues/116341
2: https://hydra.nixos.org/log/p0027bpyrykzxn9wj6k31iq2qnz1vws1-python3-3.9.6.drv (search for `utimensat`)
3: https://github.com/python/cpython/blob/bc8fd7c9c24eb71217ebdb8a12cf38e9dc4215b2/Modules/posixmodule.c#L5168
