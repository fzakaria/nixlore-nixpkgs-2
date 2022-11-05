From: "selkie-diligent" <selkie-diligent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sourcehut: go binaries (metasrht-api etc.) crash
Date: Sat, 05 Nov 2022 23:14:57 +0000
Message-ID: <199778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199778
X-GitHub-Login: selkie-diligent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On 3bacde6273b09a21a8ccfba15586fb165078fb62 (nixos-unstable) all go binaries of sourcehut (e.g. buildsrht-api, metasrht-api) crash due to `@resources` SystemCallFilter.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-build -A nixosTests.sourcehut
```
machine # [   39.282745] systemd-coredump[1439]: Process 1417 (metasrht-api) of user 996 dumped core.
machine #
machine # Module linux-vdso.so.1 with build-id 927cbcb3f6cfde11aed1dd53545e83a8591fdc27
machine # Module ld-linux-x86-64.so.2 with build-id 30bb4917d18bc05dedc9948c6ddcf66cce315138
machine # Module libc.so.6 with build-id 1433936b3a4bd2e8bc1129b0563f1c826138656f
machine # Module libpthread.so.0 with build-id 9f9122eb1d71268fd5631ec76dbc0811ea2eac0e
machine # Module api without build-id.
machine # Stack trace of thread 1417:
machine # #0  0x00000000004043ee runtime/internal/syscall.Syscall6 (api + 0x43ee)
machine # #1  0x000000000047f8bb syscall.RawSyscall (api + 0x7f8bb)
machine # #2  0x000000000047e78f syscall.Setrlimit (api + 0x7e78f)
machine # #3  0x00000000004e0bce os.init.1 (api + 0xe0bce)
machine # #4  0x0000000000449366 runtime.doInit (api + 0x49366)
machine # #5  0x00000000004492b1 runtime.doInit (api + 0x492b1)
machine # #6  0x00000000004492b1 runtime.doInit (api + 0x492b1)
machine # #7  0x00000000004492b1 runtime.doInit (api + 0x492b1)
machine # #8  0x00000000004492b1 runtime.doInit (api + 0x492b1)
machine # #9  0x000000000043bf73 runtime.main (api + 0x3bf73)
machine # #10 0x000000000046d441 runtime.goexit.abi0 (api + 0x6d441)
machine # ELF object binary architecture: AMD x86-64
machine #
machine # [   39.416495] systemd[1]: metasrht-api.service: Main process exited, code=dumped, status=31/SYS
machine # [   39.420314] systemd[1]: metasrht-api.service: Failed with result 'core-dump'.
```
full log https://0x0.st/oEZx.log

### Additional context

Found a related issue #197443.
I have tried to remove the `"~@resources"` and see if it fixes the error, which it does.
```
diff --git a/nixos/modules/services/misc/sourcehut/service.nix b/nixos/modules/services/misc/sourcehut/service.nix
index 37a439ee352..1776ec8c7be 100644
--- a/nixos/modules/services/misc/sourcehut/service.nix
+++ b/nixos/modules/services/misc/sourcehut/service.nix
@@ -108,7 +108,7 @@ let
       #SocketBindDeny = "any";
       SystemCallFilter = [
         "@system-service"
-        "~@aio" "~@keyring" "~@memlock" "~@privileged" "~@resources" "~@timer"
+        "~@aio" "~@keyring" "~@memlock" "~@privileged" "~@timer"
         "@chown" "@setuid"
       ];
       SystemCallArchitectures = "native";
```
I don't know much about this nix-module, but the definition of the SystemCallFilter seems to be part of a service-file template that is used for all sourcehut services. So I am not sure if it is really advisable or reasonable to remove the `@resources` for all of it.

### Notify maintainers

@tomberek

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199778
