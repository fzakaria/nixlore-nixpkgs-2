From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 5.8 -> 5.9.2
Date: Sat, 24 Feb 2024 07:38:32 +0000
Message-ID: <256956.c1962287678@nixpkgs.nixlore.dev>
In-Reply-To: <256956@nixpkgs.nixlore.dev>
References: <256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256956#issuecomment-1962287678
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have to remove Concurrency backdeploy, but that's unfortunate. It doesn't build with Swift 5.9 anymore, and sources were removed in the Swift 5.10 branch: https://github.com/apple/swift/commit/e54b18370d619eb766d953c2469109d03f9f7440

Because of this, I'm not sure if Swift code that uses Concurrency can be built to target macOS <12 using our toolchain. I don't see a way to remedy this. If I understand correctly, Xcode relies on old binaries to accomplish this.

---

Without Concurrency backdeploy, the build now completes (aarch64-darwin), but installation fails:
```
CMake Error at stdlib/public/libexec/swift-backtrace/cmake_install.cmake:41 (file):
  file INSTALL cannot find
  "/tmp/nix-build-swift-5.9.2.drv-0/build/swift/./libexec/swift/macosx/swift-backtrace":
  No such file or directory.
Call Stack (most recent call first):
  stdlib/public/libexec/cmake_install.cmake:42 (include)
  stdlib/public/cmake_install.cmake:142 (include)
  stdlib/cmake_install.cmake:47 (include)
  cmake_install.cmake:42 (include)


FAILED: CMakeFiles/install.util 
cd /tmp/nix-build-swift-5.9.2.drv-0/build/swift && /nix/store/0i350l1k6a0nh6a46kasawki08qsz081-cmake-3.27.9/bin/cmake -P cmake_install.cmake
ninja: build stopped: subcommand failed.
```
I've been trying to debug this a number of times already, but the CMake is dense here. I don't understand why this fails.
