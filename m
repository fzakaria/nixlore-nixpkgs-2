From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Sun, 28 Mar 2021 09:51:24 +0000
Message-ID: <117102.c808873263@nixpkgs.nixlore.dev>
In-Reply-To: <117102@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-808873263
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: This only seems to happen with the proprietary `nvidia` driver (with PRIME), so it's probably an nvidia bug (or upstream Plasma).

---

Using this, `kwin_wayland` just crashes when logging in. I've tried:
- This PR + #100057 applied to nixos-unstable
- This PR + https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-808709522 applied to nixos-unstable
- Checking out this PR and applying https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-808709522
- #100057 applied to nixos-unstable

From `journalctl -b`:
```
Mar 28 11:29:23 girafarig kernel: show_signal_msg: 78 callbacks suppressed
Mar 28 11:29:23 girafarig kernel: kwin_wayland[1339]: segfault at 18 ip 00007f8ccfc6d6d0 sp 00007ffc2cf22dd8 error 6 in libgbm.so.1.0.0[7f8ccfc6d000+7000]
Mar 28 11:29:23 girafarig kernel: Code: 2e 0f 1f 84 00 00 00 00 00 90 ff a7 b8 00 00 00 66 2e 0f 1f 84 00 00 00 00 00 ff a7 c0 00 00 00 66 2e 0f 1f 84 00 00 00 00 00 <83> 6f 18 01 75 0a ff a7 b0 00 00 00 0f 1f>
Mar 28 11:29:23 girafarig systemd[1]: Created slice system-systemd\x2dcoredump.slice.
Mar 28 11:29:23 girafarig systemd[1]: Started Process Core Dump (PID 1343/UID 0).
Mar 28 11:29:23 girafarig systemd-coredump[1344]: Process 1339 (kwin_wayland) of user 1000 dumped core.
Mar 28 11:29:23 girafarig systemd[1]: systemd-coredump@0-1343-0.service: Succeeded.
```
The above is repeated a couple of times, and then I'm returned to SDDM.

However, `kwin_wayland` does *not* segfault when checkout out #100057 (and not rebasing onto nixos-unstable). Which was running Plasma 5.20, so it seems like the upgrade to 5.21 might be why this happens.

It unbreaks if I use `nouveau` instead.

The above segfault lies in `gbm_device_destroy` btw:
```
00000000000036d0 <gbm_device_destroy>:
    36d0:       83 6f 18 01             subl   $0x1,0x18(%rdi)
    36d4:       75 0a                   jne    36e0 <gbm_device_destroy+0x10>
    36d6:       ff a7 b0 00 00 00       jmpq   *0xb0(%rdi)
    36dc:       0f 1f 40 00             nopl   0x0(%rax)
    36e0:       c3                      retq   
    36e1:       66 2e 0f 1f 84 00 00    nopw   %cs:0x0(%rax,%rax,1)
    36e8:       00 00 00 
    36eb:       0f 1f 44 00 00          nopl   0x0(%rax,%rax,1)
```
