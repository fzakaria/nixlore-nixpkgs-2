From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IOKit lacks `IOHIDCheckAccess` and associated enum members
Date: Thu, 20 Apr 2023 19:10:30 +0000
Message-ID: <227318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227318
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The IOKit headers lack `IOHIDCheckAccess` and some assorted enum members, introduced in macOS 10.15:
```log
example.c:5:11: warning: implicit declaration of function 'IOHIDCheckAccess' is invalid in C99 [-Wimplicit-function-declaration]
  switch (IOHIDCheckAccess(kIOHIDRequestTypeListenEvent)) {
          ^
example.c:5:28: error: use of undeclared identifier 'kIOHIDRequestTypeListenEvent'
  switch (IOHIDCheckAccess(kIOHIDRequestTypeListenEvent)) {
                           ^
example.c:6:8: error: use of undeclared identifier 'kIOHIDAccessTypeGranted'
  case kIOHIDAccessTypeGranted:
       ^
1 warning and 2 errors generated.
```
### Steps To Reproduce
`nix-shell -p clang libusb`
`cc example.c`
```c
#include <IOKit/hidsystem/IOHIDLib.h>
#include <stdbool.h>

bool checkHIDAccess() {
  switch (IOHIDCheckAccess(kIOHIDRequestTypeListenEvent)) {
  case kIOHIDAccessTypeGranted:
    return true;
    break;
  default:
    return false;
    break;
  }
}
```
### Expected behavior
I'm not sure what's the minimum version of macOS required for Nix is... If it's less than 10.15, then it's behaving as-expected, but in that case...

### Additional context
Is there a way to just use the system Framework in a `shell.nix`, impure as that may be?

### Notify maintainers
@copumpkin

### Metadata
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.4.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227318
