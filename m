From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disable tpm-crb on riscv64
Date: Tue, 24 Jan 2023 21:59:07 +0000
Message-ID: <212268.c1402746522@nixpkgs.nixlore.dev>
In-Reply-To: <212268@nixpkgs.nixlore.dev>
References: <212268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212268#issuecomment-1402746522
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But is the kernel ACPI symbol currently not available for riscv5, or why don't we have this module for that architecture?
```
❯ grep -rnw './' -e 'ARCH_SUPPORTS_ACPI'
./arch/arm64/Kconfig:2231:	select ARCH_SUPPORTS_ACPI
./arch/ia64/Kconfig:21:	select ARCH_SUPPORTS_ACPI
./arch/loongarch/Kconfig:47:	select ARCH_SUPPORTS_ACPI
./arch/x86/Kconfig:107:	select ARCH_SUPPORTS_ACPI
```
Yes, there is no support [for now](https://github.com/riscv-non-isa/riscv-acpi). Only arm64, ia64, loongarch and x86.
