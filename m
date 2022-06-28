From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JetBrains Rider debugger process finished with exit code 127 (diagnosed)
Date: Tue, 28 Jun 2022 15:40:50 +0000
Message-ID: <179454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179454
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to debug something with JetBrains Rider doesn't work because it has bundled binaries that have the classic NixOS external binary issues.

The error visible in Rider is:
```
Debugger process finished with exit code 127.Reattach to PID somepid
```
The following workaround that just uses `autoPatchelfHook` works for me currently:
```
nix-shell -I nixpkgs=channel:nixos-unstable -p "jetbrains.rider.overrideAttrs (o: { nativeBuildInputs = (o.nativeBuildInputs or []) ++ [ autoPatchelfHook ]; autoPatchelfHookIgnoreMissingDeps = 1; })"
```
As a sidenote, I didn't care about any of the other missing libs; it should be possible to do something like `autoPatchelfHookIgnoreMissingDeps = [ "*" ]`, which is what autoPatchelfHook itself tells you to do, because the  `= 1` variant is stated to be deprecated, but it didn't work for me.

### Diagnosis:
Originally, I didn't recognize the issue (via the return code) and started off with strace-ing to replicate the failing exec;  `strace -f -p $(pgrep java) -e execve -v -s 10000 | less` (make sure to attach to the correct PID) also yields the path to the failing executable:
```
[pid 269529] execve("/nix/store/6rm6csii5pljp9p4am8qbrkgq1bs2fla-rider-2022.1/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/bin/LLDBFrontend", ["/nix/store/6rm6csii5pljp9p4am8qbrkgq1bs2fla-rider-2022.1/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/bin/LLDBFrontend", "41961"], ["PATH=/nix/store/6rm6csii5pljp9p4am8qbrkgq1bs2fla-ride <...>
```
Running the following gives a classic invalid loader path error:
```
$ /nix/store/6rm6csii5pljp9p4am8qbrkgq1bs2fla-rider-2022.1/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/bin/LLDBFrontend
-bash: /nix/store/6rm6csii5pljp9p4am8qbrkgq1bs2fla-rider-2022.1/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/bin/LLDBFrontend: No such file or directory
```
Checking the output of `file` confirms this:
```
$ file /nix/store/6rm6csii5pljp9p4am8qbrkgq1bs2fla-rider-2022.1/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/bin/LLDBFrontend
/nix/store/6rm6csii5pljp9p4am8qbrkgq1bs2fla-rider-2022.1/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/bin/LLDBFrontend: ELF 64-bit LSB executable, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.18, BuildID[sha1]=2af41f2bab3e5111e3f71458c6b1c38e72317d73, stripped
```
There are better solutions but I just ran `sudo mkdir /lib64 && sudo ln -s $(cat $(nix-build "<nixpkgs>" -A stdenv.cc)/nix-support/dynamic-linker) /lib64/ld-linux-x86-64.so.2` to get past the loader issue.

The next issue is then:
```
$ /nix/store/6rm6csii5pljp9p4am8qbrkgq1bs2fla-rider-2022.1/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/bin/LLDBFrontend
/nix/store/6rm6csii5pljp9p4am8qbrkgq1bs2fla-rider-2022.1/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/bin/LLDBFrontend: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
`autoPatchelfHook` solves all of these.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179454
