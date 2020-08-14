From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: girara: fails to build on macOS
Date: Fri, 14 Aug 2020 14:26:02 +0000
Message-ID: <95428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95428
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build seemingly runs well until errors about invalid arguments in `nm` and failing to find `mcookie` are reported:
```
Run-time dependency check found: YES 0.15.0
Build targets in project: 13

Found ninja-1.10.0 at /nix/store/nmijywj1zlp14makgwy8rii4lic4f1sp-ninja-1.10.0/bin/ninja
Using 'STRIP' from environment with value: 'strip'
Using 'STRIP' from environment with value: 'strip'
meson: enabled parallel building
building
build flags: -j4 -l4
[33/40] Generating symbol file 'girara-gtk3@sha/libgirara-gtk3.3.dylib.symbols's.c.o'
WARNING: 'nm' does not work. Relinking will always happen on source changes.
error: nm: invalid argument --
Usage: nm [-agnopruUmxjlfAP[s segname sectname] [-] [-t format] [[-arch <arch_flag>] ...] [file ...]

[40/40] Linking target tests/test_utilsres
running tests
/nix/store/bg2jacrbpga93k8zc7cb4bblk6y1jvqm-xvfb-run/bin/.xvfb-run-wrapped: line 159: mcookie: command not found
builder for '/nix/store/lncc5bg47b1ayffac8b5jwm7hqq3jmpr-girara-0.3.5.drv' failed with exit code 127
error: build of '/nix/store/lncc5bg47b1ayffac8b5jwm7hqq3jmpr-girara-0.3.5.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95428
