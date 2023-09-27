From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Wed, 27 Sep 2023 09:27:18 +0000
Message-ID: <243242.c1737038468@nixpkgs.nixlore.dev>
In-Reply-To: <243242@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#issuecomment-1737038468
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross to riscv64 is broken for the same reason:
```
FAILED: src/boot/efi/addonriscv64.efi.stub
/build/source/tools/elf2efi.py --version-major=254 --version-minor=0 --efi-major=1 --efi-minor=1 --subsystem=10 --minimum-sections=15 src/boot/efi/addonriscv64.elf.stub src/boot/efi/addonriscv64.efi.stub
Traceback (most recent call last):
  File "/build/source/tools/elf2efi.py", line 601, in <module>
    main()
  File "/build/source/tools/elf2efi.py", line 597, in main
    elf2efi(parser.parse_args())
  File "/build/source/tools/elf2efi.py", line 499, in elf2efi
    pe_reloc_s = convert_elf_relocations(elf, opt, sections)
  File "/build/source/tools/elf2efi.py", line 388, in convert_elf_relocations
    raise RuntimeError("ELF .dynamic section is missing.")
RuntimeError: ELF .dynamic section is missing.
```
