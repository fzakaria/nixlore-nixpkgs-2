From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cling: update to 0.9
Date: Mon, 21 Nov 2022 00:31:25 +0000
Message-ID: <202114.c1321293893@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114#issuecomment-1321293893
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @vgvassilev, I saw you made the latest release of Cling and I was hoping to ask you for some packaging help so that we can bring Cling 0.9 to Nixpkgs :)

I bumped the Cling and Clang source versions and changed LLVM to version 9, but I'm currently running into some CMake issues. Any chance you could point me towards the proper arguments?

```shellSession
> nix build .#cling -L

...
cling-unwrapped> CMake Error at /nix/store/gzxv33q3ah7065d3x4qb0xdl2dgf1g41-llvm-9.0.1-dev/lib/cmake/llvm/AddLLVM.cmake:637 (add_custom_target):
cling-unwrapped>   add_custom_target cannot create target "install-clang-cpp" because another
cling-unwrapped>   target with the same name already exists.  The existing target is a custom
cling-unwrapped>   target created in source directory "/build/clang/tools/driver".  See
cling-unwrapped>   documentation for policy CMP0002 for more details.
cling-unwrapped> Call Stack (most recent call first):
cling-unwrapped>   cmake/modules/AddClang.cmake:117 (add_llvm_install_targets)
cling-unwrapped>   tools/clang-shlib/CMakeLists.txt:18 (add_clang_library)
```
