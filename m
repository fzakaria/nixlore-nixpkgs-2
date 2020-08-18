From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aisleriot: 3.22.9 -> 3.22.11
Date: Tue, 18 Aug 2020 08:50:36 +0000
Message-ID: <95671.c675350265@nixpkgs.nixlore.dev>
In-Reply-To: <95671@nixpkgs.nixlore.dev>
References: <95671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95671#issuecomment-675350265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the derivation output, previously:

```ShellSession
$ file result/lib/aisleriot/guile/2.0/accordion.go
result/lib/aisleriot/guile/2.0/accordion.go: Guile Object, little endian, 64bit, bytecode v2.0
```

now:

```ShellSession
$ file result/bin/.sol-wrapped 
result/bin/.sol-wrapped: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/mh78fk3x12q2a77srgkzv16h0irl8r61-glibc-2.31/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
$ file result/lib/aisleriot/guile/2.2/athena.go
result/lib/aisleriot/guile/2.2/athena.go: ELF 64-bit LSB shared object, no machine, version 1 (embedded), dynamically linked, with debug_info, not stripped
$ patchelf --print-rpath result/lib/aisleriot/guile/2.2/athena.go
patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
```

**Edit:** the warning comes from `pkgs/build-support/setup-hooks/audit-tmpdir.sh` but incorrectly recognized Guile object files are still the underlying issue.
