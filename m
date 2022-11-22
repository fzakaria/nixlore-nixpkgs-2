From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Tue, 22 Nov 2022 14:09:06 +0000
Message-ID: <201027.c1323735462@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1323735462
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry in advance for a bit of off-topic regarding this PR.
> 
> I'm trying to build the new `fluffychat` version `1.7.0` with these changes for the ZHF campaign, see my current WIP here: [master...teutat3s:zhf/fluffychat](https://github.com/NixOS/nixpkgs/compare/master...teutat3s:zhf/fluffychat)
> 
> I hope to find advice how to fix the following error from you more experienced flutter nixpkgs maintainers:
> 
> ```
> CMake Error at /nix/store/rxb9zl1mdx9f2n3z0nyv9zhngj3f2pw0-cmake-3.24.3/share/cmake-3.24/Modules/FindPkgConfig.cmake:607 (message):
>   A required package was not found                        ⣷
> Call Stack (most recent call first):                      ⣯
>   /nix/store/rxb9zl1mdx9f2n3z0nyv9zhngj3f2pw0-cmake-3.24.3/share/cmake-3.24/Modules/FindPkgConfig.cmake:829 (_pkg_check_modules_internal)
>   flutter/ephemeral/.plugin_symlinks/flutter_secure_storage_linux/linux/CMakeLists.txt:13 (pkg_check_modules)
> ```
> 
> Here the relevant line from `CMakeLists.txt`:
> 
> ```
> ──────────────────────────────────────────────────────────────────────
>        │ File: /tmp/nix-build-fluffychat-1.7.0-deps-flutter-v3.3.8-x86_64-linux.tar.gz.drv-0/tmp.9iISRQ23k4/.pub-cache/hosted/pub.dartlang.org/flutter_secure_storage_linux-1.1.1/linux/CMakeLists.txt
> ...
>   13   │ pkg_check_modules(LIBSECRET REQUIRED IMPORTED_TARGET libsecret-1>=0.18.4)
> ...
> ```
> 
> I have `libsecret` in the `buildInputs`, don't understand why it doesn't find it... does anybody have an idea?

Add `pkg-config` to the `nativeBuildInputs`. It has a hook that adds all included libraries to the search path.
