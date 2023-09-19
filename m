From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Tue, 19 Sep 2023 16:05:06 +0000
Message-ID: <253764.c1725966434@nixpkgs.nixlore.dev>
In-Reply-To: <253764@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#issuecomment-1725966434
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, we still need capset for `wake_on_lan` at least, likely because it still needs to send raw frames that are not icmp echo requests. Testing `ping` next.

```
vm-test-run-home-assistant> hass # [   57.707285] hass[1348]: 2023-09-19 16:03:05.295 INFO (MainThread) [homeassistant.components.switch] Setting up switch.wake_on_lan
vm-test-run-home-assistant> hass # [   57.916967] audit: type=1326 audit(1695139385.306:3): auid=4294967295 uid=286 gid=286 ses=4294967295 subj=kernel pid=1426 comm="ping" exe="/nix/store/0
vm-test-run-home-assistant> hass # [   57.777660] systemd[1]: Started Process Core Dump (PID 1427/UID 0).
vm-test-run-home-assistant> hass # [   57.934219] systemd-coredump[1428]: Process 1426 (ping) of user 286 dumped core.
vm-test-run-home-assistant> hass # 
vm-test-run-home-assistant> hass # Module libunistring.so.5 without build-id.
vm-test-run-home-assistant> hass # Module libidn2.so.0 without build-id.
vm-test-run-home-assistant> hass # Module libcap.so.2 without build-id.
vm-test-run-home-assistant> hass # Module ping without build-id.
vm-test-run-home-assistant> hass # Stack trace of thread 1426:
vm-test-run-home-assistant> hass # #0  0x00007f746e01797b capset (libc.so.6 + 0x10897b)
vm-test-run-home-assistant> hass # #1  0x00007f746e129aa8 n/a (libcap.so.2 + 0x3aa8)
vm-test-run-home-assistant> hass # #2  0x00000000004079ae limit_capabilities (ping + 0x79ae)
vm-test-run-home-assistant> hass # #3  0x00000000004036c1 main (ping + 0x36c1)
vm-test-run-home-assistant> hass # #4  0x00007f746df32ace __libc_start_call_main (libc.so.6 + 0x23ace)
vm-test-run-home-assistant> hass # #5  0x00007f746df32b89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
vm-test-run-home-assistant> hass # #6  0x00000000004045d5 _start (ping + 0x45d5)
vm-test-run-home-assistant> hass # ELF object binary architecture: AMD x86-64
vm-test-run-home-assistant> hass # 
vm-test-run-home-assistant> hass # [   57.983225] systemd[1]: systemd-coredump@1-1427-0.service: Deactivated successfully.
