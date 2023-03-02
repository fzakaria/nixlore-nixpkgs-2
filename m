From: "mryndzionek" <mryndzionek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cubicsdr` crashes on start
Date: Thu, 02 Mar 2023 17:07:30 +0000
Message-ID: <219206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219206
X-GitHub-Login: mryndzionek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
CubicSDR installed from unstable crashes almost immediately.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run 'CubicSDR'
2. Observe the crash - 'Program received signal SIGILL, Illegal instruction.'

### Expected behavior
The application should start, GUI should appear.

### Additional context
Backtrace from GDB:
```
Program received signal SIGILL, Illegal instruction.
0x00007ffff7c2cc78 in nco_crcf_create () from /nix/store/h9cm2ycz9yk615fspx59nji6v1z98qd4-liquid-dsp-1.5.0/lib/libliquid.so
(gdb) backtrace 
#0  0x00007ffff7c2cc78 in nco_crcf_create () from /nix/store/h9cm2ycz9yk615fspx59nji6v1z98qd4-liquid-dsp-1.5.0/lib/libliquid.so
#1  0x00000000005a6c4a in SpectrumVisualProcessor::SpectrumVisualProcessor() ()
#2  0x00000000005b3408 in SpectrumVisualDataThread::SpectrumVisualDataThread() ()
#3  0x00000000004bd72b in CubicSDR::OnInit() ()
#4  0x00007ffff6ff8c2a in wxEntry(int&, wchar_t**) () from /nix/store/ihsr9861xnbccs8d2gmz0kbkzjy3ack1-wxwidgets-3.2.2.1/lib/libwx_baseu-3.2.so.0
#5  0x00000000004a9a7e in main ()
```

### Notify maintainers
@lasandell

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-67-generic, Linux Mint, 21.1 (Vera), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.0`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219206
