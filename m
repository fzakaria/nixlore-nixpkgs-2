From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/swap: improve randomEncrytion
Date: Tue, 16 May 2023 12:34:20 +0000
Message-ID: <230153.c1549578282@nixpkgs.nixlore.dev>
In-Reply-To: <230153@nixpkgs.nixlore.dev>
References: <230153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230153#issuecomment-1549578282
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This change](https://github.com/NixOS/nixpkgs/pull/230153/files#diff-fca54de1695c8ec4385ec5e8d7bbe1d805ec4fdc8172cf405d78299b4acf9795R283) causes `mkswap-swapfile.service` to fail on my system using a `swapfile` - not sure why this wasn't caught by the swapfile test.

```
May 16 12:51:52 hostname mkswap-swapfile-start[670]: /nix/store/ll81vz318g6w74iksjq0fgyv2lm0fz5d-unit-script-mkswap-swapfile-start/bin/mkswap-swapfile-start: line 14: /swapfile: Permission denied
```
```
❯ bat /nix/store/ll81vz318g6w74iksjq0fgyv2lm0fz5d-unit-script-mkswap-swapfile-start/bin/mkswap-swapfile-start
───────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ File: /nix/store/ll81vz318g6w74iksjq0fgyv2lm0fz5d-unit-script-mkswap-swapfile-start/bin/mkswap-swapfile-start
───────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ #!/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash
   2   │ set -e
   3   │ currentSize=$(( $(stat -c "%s" "$DEVICE" 2>/dev/null || echo 0) / 1024 / 1024 ))
   4   │ if [[ ! -b "$DEVICE" && "18432" != "$currentSize" ]]; then
   5   │   # Disable CoW for CoW based filesystems like BTRFS.
   6   │   truncate --size 0 "$DEVICE"
   7   │   chattr +C "$DEVICE" 2>/dev/null || true
   8   │
   9   │   dd if=/dev/zero of="$DEVICE" bs=1M count=18432
  10   │   chmod 0600 /swapfile
  11   │   mkswap /swapfile
  12   │ fi
  13   │
  14   │ /swapfile swapfile
  15   │ mkswap /swapfile
  16   │
  17   │
  18   │
```
