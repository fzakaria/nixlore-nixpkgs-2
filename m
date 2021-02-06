From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox hardware video acceleration failes due to missing kcmp() system call
Date: Sat, 06 Feb 2021 12:09:35 +0000
Message-ID: <112082.c774465909@nixpkgs.nixlore.dev>
In-Reply-To: <112082@nixpkgs.nixlore.dev>
References: <112082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112082#issuecomment-774465909
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To make this work, the CHECKPOINT_RESTORE config option needs to be enabled in Linux.

Sounds good to me, thanks for the detailed analysis!
We currently set `CHECKPOINT_RESTORE` only for CRIU (66080ae4d8b0ae5830f2671d5e33cec7649a64ac, cc @bendlas) but setting `EXPERT` as well shouldn't be required anymore. And on Debian Buster `CHECKPOINT_RESTORE=y` is also set by default:
```console
$ grep CHECKPOINT /boot/config-4.19.0-14-amd64
CONFIG_CHECKPOINT_RESTORE=y
```

From `init/Kconfig`:
```
config CHECKPOINT_RESTORE
        bool "Checkpoint/restore support"
        select PROC_CHILDREN
        default n
        help
          Enables additional kernel features in a sake of checkpoint/restore.
          In particular it adds auxiliary prctl codes to setup process text,
          data and heap segment sizes, and a few additional /proc filesystem
          entries.

          If unsure, say N here.
```

So in `pkgs/os-specific/linux/kernel/common-config.nix` we should be able to replace:
```
    criu = optionalAttrs (features.criu or false) ({
      EXPERT              = yes;
      CHECKPOINT_RESTORE  = yes;
    } // optionalAttrs (features.criu_revert_expert or true) {
      RFKILL_INPUT          = option yes;
      HID_PICOLCD_FB        = option yes;
      HID_PICOLCD_BACKLIGHT = option yes;
      HID_PICOLCD_LCD       = option yes;
      HID_PICOLCD_LEDS      = option yes;
      HID_PICOLCD_CIR       = option yes;
      DEBUG_MEMORY_INIT     = option yes;
    });
```
with just `CHECKPOINT_RESTORE  = yes;` and an explanation that this is required for CRIU and Mesa.
