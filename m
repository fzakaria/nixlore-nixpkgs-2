From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux kernel 5.11 hardened: error build
Date: Thu, 25 Mar 2021 10:13:35 +0000
Message-ID: <117571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117571
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Build log:
```
builder for '/nix/store/kb8jgbcj88pp61knx1qx32r499kd40kf-linux-config-5.11.7.drv' failed with exit code 255; last 10 log lines:
  warning: unused option: INET_MPTCP_DIAG
  warning: unused option: INET_RAW_DIAG
  warning: unused option: INET_TCP_DIAG
  warning: unused option: INET_UDP_DIAG
  warning: unused option: KEXEC_FILE
  error: unused option: PAGE_POISONING_NO_SANITY
  error: unused option: PAGE_POISONING_ZERO
  warning: unused option: RCU_PERF_TEST
  warning: unused option: SECURITY_WRITABLE_HOOKS
  warning: option not set correctly: STRICT_DEVMEM (wanted 'y', got 'n')
cannot build derivation '/nix/store/lvlv62yag4ndbc5j6a83kvxyjgacp7i0-linux-5.11.7.drv': 1 dependencies couldn't be built
[1 built (1 failed), 1 copied (112.2 MiB), 112.2 MiB DL]
error: build of '/nix/store/lvlv62yag4ndbc5j6a83kvxyjgacp7i0-linux-5.11.7.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
Change to `linux_latest_for_hardened = pkgs.linux_5_11;` in `pkgs/top-level/all-packages.nix`

cc @NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117571
