From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages_rocm.llvm explore splitting the output
Date: Sun, 09 Jul 2023 03:40:27 +0000
Message-ID: <242401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242401
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

on my system many of the largest include dirs are from rocm packages

```
6.0M    /nix/store/l1w0j967cmbwwvs1hiwwgkr0zw88jc4y-rocm-llvm-clang-5.4.4/lib/clang/15.0.0/include/
6.1M    /nix/store/ai03g6yimz2rfid2b983nh7ksw5db06q-rocm-llvm-llvm-5.4.4/include/
7.8M    /nix/store/gcf2fgvjxvq59ailnm5lfhwpf5i9q9n2-gcc-12.3.0/lib/gcc/i686-unknown-linux-gnu/12.3.0/plugin/include/
12M     /nix/store/gcf2fgvjxvq59ailnm5lfhwpf5i9q9n2-gcc-12.3.0/include/
14M     /nix/store/jfkg8g29kgnx8im1dpb9hnjxza3gb9jf-qtbase-6.5.1/include/
18M     /nix/store/7yf7slxfqshljr89mcg7ywmj0g4fhldi-clang-14.0.6-lib/lib/clang/14.0.6/include/
18M     /nix/store/bfxhrxlbabg79z85mlyai9favwvjiqgf-qtbase-5.15.9-dev/include/
18M     /nix/store/l1w0j967cmbwwvs1hiwwgkr0zw88jc4y-rocm-llvm-clang-5.4.4/include/
19M     /nix/store/sf2x7k9jxn20dwr5vdch0y3gf42s2g45-llvm-16.0.6-dev/include/
22M     /nix/store/bxrhq6050zdaq5ldvlwhx3045y5dqlfw-rocm-llvm-llvm-5.4.4/include/
```



### Steps to reproduce

`nix path-info -r /run/current-system | xargs -i fd --type d --glob 'include' {} 2>/dev/null | xargs du -shc --apparent-size | sort -hk1`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242401
