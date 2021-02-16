From: "fanzeyi" <fanzeyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Tue, 16 Feb 2021 06:06:01 +0000
Message-ID: <105038.c779605757@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-779605757
X-GitHub-Login: fanzeyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So Python 3.9.1 should have ctypes work on Big Sur. Nix's Python still doesn't work because nixpkg's build doesn't provide `mach-o/dyld.h` header. Causing this check to fail:

https://github.com/python/cpython/commit/41761933c1c30bb6003b65eef1ba23a83db4eae4#diff-90d08e583c4c9c6f391b2ae90f819f600a6326928ea9512c9e0c6d98e9f29ac2R12040

I'm checking if there is any way to fix it. (I saw there is `nixpkgs.darwin.dyld` but it doesn't seem to solve the issue)
