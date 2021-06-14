From: "fakedrake" <fakedrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang-tools not properly wrapped
Date: Mon, 14 Jun 2021 19:22:21 +0000
Message-ID: <126873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126873
X-GitHub-Login: fakedrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

clang-tools can't find `stddef.h`.

**To Reproduce**
Steps to reproduce the behavior:
```
$ cat main.cpp
#include <vector>
int main () { return 0; }        
$ clang-tidy main.cpp --                                                                                                                                                                                                                    
$ echo $?
0
$ nix-shell -p clang-tools --command "clang-tidy main.cpp --"
/nix/store/75d0ra57gdcsmgqrrx42lrpvx97bvynb-bash-4.4-p23/bin/sh: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
1 error generated.
Error while processing /tmp/test-dir/main.cpp.
/nix/store/wdcxsq9hlhv17sbny4wdcxif4qya4hfm-gcc-10.3.0/include/c++/10.3.0/bits/cxxabi_init_exception.h:38:10: error: 'stddef.h' file not found [clang-diagnostic-error]
#include <stddef.h>
         ^
Found compiler error(s).
```
**Notify maintainers**
@primeos

**Metadata**
```                                                                                                                                                                                                             $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-135-generic, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(christosp): `"nixpkgs-21.05pre291442.278bcdce1f0"`
 - nixpkgs: `/home/christosp/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126873
