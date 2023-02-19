From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable ACPI_FPDT, ACPI_HMAT, ACPI_APEI, ACPI_APEI_GHES, ACPI_DPTF
Date: Sun, 19 Feb 2023 19:39:32 +0000
Message-ID: <209667.c1436074100@nixpkgs.nixlore.dev>
In-Reply-To: <209667@nixpkgs.nixlore.dev>
References: <209667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209667#issuecomment-1436074100
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke the LTS build: https://hydra.nixos.org/build/209997935/nixlog/1/tail

It seems that it broke i686 kernels specifically.
```
GOT: #
GOT: make[1]: Leaving directory '/build/linux-6.1.12/build'
GOT: make: Leaving directory '/build/linux-6.1.12'
error: unused option: ACPI_FPDT
error: unused option: ACPI_HMAT
warning: unused option: ANDROID
warning: unused option: BPF_LSM
warning: unused option: KEXEC_FILE
warning: unused option: NUMA
```
I don't understand why other options that are not available for i686 are marked as warnings but ACPI_FPDT, ACPI_HMAT are marked as errors.

Another thing that doesn't make sense is that cross compiling for risc-v works just fine:
```
ux-gnu> GOT: #
linux-config-riscv64-unknown-linux-gnu> GOT: make[1]: Leaving directory '/build/linux-6.1.12/build'
linux-config-riscv64-unknown-linux-gnu> GOT: make: Leaving directory '/build/linux-6.1.12'
linux-config-riscv64-unknown-linux-gnu> warning: unused option: ACPI_APEI
linux-config-riscv64-unknown-linux-gnu> warning: unused option: ACPI_APEI_GHES
linux-config-riscv64-unknown-linux-gnu> warning: unused option: ACPI_FPDT
linux-config-riscv64-unknown-linux-gnu> warning: unused option: ACPI_HMAT
```
I did test this previously, but somehow it fails only on i686?
