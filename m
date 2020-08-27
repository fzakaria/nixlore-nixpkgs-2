From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lcov: 1.14 -> 1.15
Date: Thu, 27 Aug 2020 20:09:27 +0000
Message-ID: <96495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96495
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update lcov from 1.14 to 1.15. This removes some applied patches and adds support for gcc 9.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - Created project with
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).\

Tested by making a small project and generating coverage:
```cpp
// main.cpp
#include <iostream>

int main(int argc, char* argv[]) {
  if (argc == 1)
    std::cout << "hello, world!\n";
  else
    std::cout << "goodbye, world\n";

  return 0;
}
```
```sh
# lcov.sh
#!/usr/bin/env bash

lcov --no-external --capture --initial --directory . --output-file /tmp/test_base.info
./build/test abc
lcov --no-external --capture --directory . --output-file /tmp/test_test.info

lcov --add-tracefile /tmp/test_base.info --add-tracefile /tmp/test_test.info --output-file /tmp/test_total.info
rm -rf /tmp/test-lcov/
mkdir /tmp/test-lcov/

genhtml --prefix . --ignore-errors source /tmp/test_total.info --legend --title "commit SHA1" --output-directory=/tmp/test-lcov
```
```cmake
# CMakeLists.txt
cmake_minimum_required(VERSION 3.17)
project(TestProject)

add_executable(test main.cpp)
target_compile_options(test PRIVATE -fprofile-arcs -ftest-coverage)
target_link_libraries(test -fprofile-arcs)

```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96495
base-commit: 90bc79c7cf5d0355e344db5181e4d63262f59a5c
