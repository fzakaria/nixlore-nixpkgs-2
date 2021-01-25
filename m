From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rr fails to build in unstable
Date: Mon, 25 Jan 2021 11:44:23 +0000
Message-ID: <110756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110756
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Checkout nixos-unstable (or use unstable channel)
2. Build `rr` ( `nix-shell -p rr` fails as does `nix-build -A pkgs.rr`)

**Expected behavior**
`rr` package is built successfully.

**Screenshots**
```
[100%] Built target x87env
[100%] Built target user_ignore_sig
[100%] Built target fcntl_rw_hints
[100%] Built target thread_open_race
[100%] Built target search
[100%] Built target nscd
[100%] Built target watchpoint_no_progress
[100%] Built target watchpoint_size_change
[100%] Built target constructor
[100%] Built target threaded_syscall_spam
[100%] Linking CXX executable bin/rr
/nix/store/wcz8lsibkw2nikdb0bjl22p75lfwahzr-binutils-2.35.1/bin/ld.bfd: /build/rr.rBJ93I.ltrans0.ltrans.o: in function `rr::AddressSpace::AddressSpace(rr::Task*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, unsigned int)':
/build/source/src/AddressSpace.cc:1632: undefined reference to `rr_syscall_addr'
/nix/store/wcz8lsibkw2nikdb0bjl22p75lfwahzr-binutils-2.35.1/bin/ld.bfd: bin/rr: hidden symbol `rr_syscall_addr' isn't defined
/nix/store/wcz8lsibkw2nikdb0bjl22p75lfwahzr-binutils-2.35.1/bin/ld.bfd: final link failed: bad value
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/rr.dir/build.make:1228: bin/rr] Error 1
make[1]: *** [CMakeFiles/Makefile2:5597: CMakeFiles/rr.dir/all] Error 2
make: *** [Makefile:182: all] Error 2
builder for '/nix/store/d406ixnsmw1b1qr10incwnhx3qwjjnym-rr-5.4.0.drv' failed with exit code 2
error: build of '/nix/store/d406ixnsmw1b1qr10incwnhx3qwjjnym-rr-5.4.0.drv' on 'ssh://bob@m5' failed: builder for '/nix/store/d406ixnsmw1b1qr10incwnhx3qwjjnym-rr-5.4.0.drv' failed with exit code 2
builder for '/nix/store/d406ixnsmw1b1qr10incwnhx3qwjjnym-rr-5.4.0.drv' failed with exit code 1
error: build of '/nix/store/d406ixnsmw1b1qr10incwnhx3qwjjnym-rr-5.4.0.drv' failed
```
**Additional context**
I think it broke over the holidays... I'll try to get a more exact time/commit range.

**Notify maintainers**

@thoughtpolice @nbp

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.89, NixOS, 21.03.git.4a2481f0c70 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.03pre208171.2e8fc97dbfa"`
 - nixpkgs: `/etc/nixos/aij/unstable`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - rr
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110756
