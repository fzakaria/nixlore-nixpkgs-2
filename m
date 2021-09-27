From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dumped core when building llvm and git packages
Date: Mon, 27 Sep 2021 15:36:15 +0000
Message-ID: <139639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139639
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When building llvm and git packages, massive coredump errors are displayed in the journal

**Steps To Reproduce**
Run build llvm or git

Journal log:
```
...
kernel: show_signal: 85 callbacks suppressed
kernel: traps: git[122463] general protection fault ip:4eeb50 sp:7fffffff7ea0 error:0 in git[405000+25b000]
systemd[1]: Created slice system-systemd\x2dcoredump.slice.
systemd[1]: Started Process Core Dump (PID 122491/UID 0).
systemd-coredump[122648]: Resource limits disable core dumping for process 122463 (git).
systemd-coredump[122648]: [🡕] Process 122463 (git) of user 30011 dumped core.
systemd[1]: systemd-coredump@0-122491-0.service: Succeeded.
kernel: traps: git[123836] general protection fault ip:4eeb50 sp:7fffffff83b0 error:0 in git[405000+25b000]
systemd[1]: Started Process Core Dump (PID 123869/UID 0).
systemd-coredump[123980]: Resource limits disable core dumping for process 123836 (git).
systemd-coredump[123980]: [🡕] Process 123836 (git) of user 30011 dumped core.
systemd[1]: systemd-coredump@1-123869-0.service: Succeeded.
kernel: git[125117]: segfault at 40 ip 0000000000623e29 sp 00007fffffff7150 error 4 in git[405000+25b000]
kernel: Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 d2 f4 ff ff 39 5c 24 10 0f 84 80 07 00 00 49 8b 96 58 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
systemd[1]: Started Process Core Dump (PID 125147/UID 0).
systemd-coredump[125260]: Resource limits disable core dumping for process 125117 (git).
systemd-coredump[125260]: [🡕] Process 125117 (git) of user 30011 dumped core.
systemd[1]: systemd-coredump@2-125147-0.service: Succeeded.
kernel: git[127338]: segfault at 40 ip 0000000000623e29 sp 00007fffffff7340 error 4 in git[405000+25b000]
kernel: Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 d2 f4 ff ff 39 5c 24 10 0f 84 80 07 00 00 49 8b 96 58 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
systemd[1]: Started Process Core Dump (PID 127395/UID 0).
systemd-coredump[127515]: Resource limits disable core dumping for process 127338 (git).
systemd-coredump[127515]: [🡕] Process 127338 (git) of user 30011 dumped core.
systemd[1]: systemd-coredump@3-127395-0.service: Succeeded.
kernel: hrtimer: interrupt took 21011 ns
...
systemd[1]: Started Process Core Dump (PID 51698/UID 0).
systemd-coredump[51811]: Resource limits disable core dumping for process 51690 (CodeGenTests).
systemd-coredump[51811]: [🡕] Process 51690 (CodeGenTests) of user 30001 dumped core.
systemd[1]: systemd-coredump@4-51698-0.service: Succeeded.
systemd[1]: Started Process Core Dump (PID 55830/UID 0).
systemd-coredump[55848]: Resource limits disable core dumping for process 55800 (SupportTests).
systemd-coredump[55848]: [🡕] Process 55800 (SupportTests) of user 30001 dumped core.
systemd[1]: systemd-coredump@5-55830-0.service: Succeeded.
systemd[1]: Started Process Core Dump (PID 66605/UID 0).
systemd[1]: Started Process Core Dump (PID 66618/UID 0).
systemd[1]: Started Process Core Dump (PID 66841/UID 0).
systemd-coredump[66619]: Resource limits disable core dumping for process 66490 (llvm-as).
systemd-coredump[66619]: [🡕] Process 66490 (llvm-as) of user 30001 dumped core.
systemd[1]: systemd-coredump@6-66605-0.service: Succeeded.
systemd-coredump[66637]: Resource limits disable core dumping for process 66494 (llvm-as).
systemd-coredump[66637]: [🡕] Process 66494 (llvm-as) of user 30001 dumped core.
systemd[1]: systemd-coredump@7-66618-0.service: Succeeded.
systemd-coredump[66863]: Resource limits disable core dumping for process 66793 (opt).
systemd-coredump[66863]: [🡕] Process 66793 (opt) of user 30001 dumped core.
systemd[1]: systemd-coredump@8-66841-0.service: Succeeded.
systemd[1]: Started Process Core Dump (PID 67161/UID 0).
systemd[1]: Started Process Core Dump (PID 67163/UID 0).
systemd[1]: Started Process Core Dump (PID 67182/UID 0).
systemd[1]: Started Process Core Dump (PID 67181/UID 0).
systemd[1]: Started Process Core Dump (PID 67183/UID 0).
systemd[1]: Started Process Core Dump (PID 67184/UID 0).
systemd[1]: Started Process Core Dump (PID 67192/UID 0).
systemd[1]: Started Process Core Dump (PID 67187/UID 0).
systemd[1]: Started Process Core Dump (PID 67197/UID 0).
systemd[1]: Started Process Core Dump (PID 67204/UID 0).
kernel: Pid 63293(llvm-as) over core_pipe_limit
kernel: Skipping core dump
systemd[1]: Started Process Core Dump (PID 67196/UID 0).
kernel: Pid 63298(llvm-as) over core_pipe_limit
kernel: Skipping core dump
systemd[1]: Started Process Core Dump (PID 67216/UID 0).
kernel: Pid 63303(llvm-as) over core_pipe_limit
kernel: Pid 63301(llvm-as) over core_pipe_limit
kernel: Skipping core dump
kernel: Skipping core dump
kernel: Pid 63294(llvm-as) over core_pipe_limit
kernel: Skipping core dump
systemd[1]: Started Process Core Dump (PID 67228/UID 0).
systemd[1]: Started Process Core Dump (PID 67231/UID 0).
kernel: Pid 63297(llvm-as) over core_pipe_limit
kernel: Skipping core dump
systemd[1]: Started Process Core Dump (PID 67234/UID 0).
kernel: Pid 63302(llvm-as) over core_pipe_limit
kernel: Skipping core dump
systemd[1]: Started Process Core Dump (PID 67235/UID 0).
kernel: Pid 63318(llvm-as) over core_pipe_limit
kernel: Skipping core dump
kernel: Pid 63312(llvm-as) over core_pipe_limit
kernel: Skipping core dump
kernel: Pid 63320(llvm-as) over core_pipe_limit
kernel: Skipping core dump
kernel: Pid 63319(llvm-as) over core_pipe_limit
kernel: Skipping core dump
systemd-coredump[67217]: Resource limits disable core dumping for process 67153 (llvm-as).
systemd-coredump[67217]: [🡕] Process 67153 (llvm-as) of user 30001 dumped core.
systemd-coredump[67171]: Resource limits disable core dumping for process 67114 (llvm-as).
systemd-coredump[67171]: [🡕] Process 67114 (llvm-as) of user 30001 dumped core.
systemd[1]: systemd-coredump@12-67181-0.service: Succeeded.
systemd[1]: systemd-coredump@9-67161-0.service: Succeeded.
systemd-coredump[67195]: Resource limits disable core dumping for process 67100 (llvm-as).
systemd-coredump[67195]: [🡕] Process 67100 (llvm-as) of user 30001 dumped core.
systemd[1]: systemd-coredump@10-67163-0.service: Succeeded.
systemd-coredump[67221]: Resource limits disable core dumping for process 67130 (llvm-as).
systemd-coredump[67221]: [🡕] Process 67130 (llvm-as) of user 30001 dumped core.
systemd[1]: systemd-coredump@13-67183-0.service: Succeeded.
systemd-coredump[67246]: Resource limits disable core dumping for process 67165 (llvm-as).
systemd-coredump[67246]: [🡕] Process 67165 (llvm-as) of user 30001 dumped core.
systemd-coredump[67239]: Resource limits disable core dumping for process 67164 (llvm-as).
systemd-coredump[67239]: [🡕] Process 67164 (llvm-as) of user 30001 dumped core.
systemd-coredump[67223]: Resource limits disable core dumping for process 67135 (llvm-as).
systemd-coredump[67223]: [🡕] Process 67135 (llvm-as) of user 30001 dumped core.
systemd-coredump[67278]: Resource limits disable core dumping for process 67180 (llvm-as).
systemd-coredump[67278]: [🡕] Process 67180 (llvm-as) of user 30001 dumped core.
systemd[1]: systemd-coredump@20-67216-0.service: Succeeded.
systemd[1]: systemd-coredump@17-67197-0.service: Succeeded.
systemd[1]: systemd-coredump@14-67184-0.service: Succeeded.
systemd[1]: systemd-coredump@24-67235-0.service: Succeeded.
...
```
### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.19-hardened1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre318367.37280c84c3e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Checked on branch e3e5fc9bf1c7cbd32a28e2c83a295c12a36e250d and 955d01c675cd8118404dd21b6fa50330520ef810

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139639
