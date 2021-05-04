From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland{.bin,-scanner}: Add a pkg-config file for cross-compilation
Date: Tue, 04 May 2021 18:41:05 +0000
Message-ID: <121726.c832160170@nixpkgs.nixlore.dev>
In-Reply-To: <121726@nixpkgs.nixlore.dev>
References: <121726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121726#issuecomment-832160170
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference:
```console
$ grep -R wayland-1.19.0-bin /nix/store/br05lmmjy3zrialrbh6pg63cyy32hc4f-wayland-1.19.0-dev
/nix/store/br05lmmjy3zrialrbh6pg63cyy32hc4f-wayland-1.19.0-dev/nix-support/propagated-build-inputs: /nix/store/jxf0qi6acz5f851pl08bq66y5iqx93hq-wayland-1.19.0-bin /nix/store/g38v6dddxiz748b53n4kbpcjmbbzmw6a-wayland-1.19.0
/nix/store/br05lmmjy3zrialrbh6pg63cyy32hc4f-wayland-1.19.0-dev/lib/pkgconfig/wayland-scanner.pc:bindir=/nix/store/jxf0qi6acz5f851pl08bq66y5iqx93hq-wayland-1.19.0-bin/bin
$ cat /nix/store/br05lmmjy3zrialrbh6pg63cyy32hc4f-wayland-1.19.0-dev/lib/pkgconfig/wayland-scanner.pc
prefix=/nix/store/g38v6dddxiz748b53n4kbpcjmbbzmw6a-wayland-1.19.0
libdir=${prefix}/lib
includedir=/nix/store/br05lmmjy3zrialrbh6pg63cyy32hc4f-wayland-1.19.0-dev/include

datarootdir=${prefix}/share
pkgdatadir=${datarootdir}/wayland
bindir=/nix/store/jxf0qi6acz5f851pl08bq66y5iqx93hq-wayland-1.19.0-bin/bin
wayland_scanner=${bindir}/wayland-scanner

Name: Wayland Scanner
Description: Wayland scanner
Version: 1.19.0
Cflags: -I${includedir}
```

Not sure how difficult it is to avoid a reference to `$bin` in `$dev/nix-support/propagated-build-inputs` (`wayland-scanner` stretches the purpose of multiple output derivations a bit) and if we should get in touch with upstream for generating a "smaller" `wayland-scanner.pc` (I don't think it should need/reference all the other paths).
