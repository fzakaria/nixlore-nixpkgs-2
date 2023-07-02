From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix c++ headers when same triplet cross compiling
Date: Sun, 02 Jul 2023 05:42:44 +0000
Message-ID: <240435.c1616387863@nixpkgs.nixlore.dev>
In-Reply-To: <240435@nixpkgs.nixlore.dev>
References: <240435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240435#issuecomment-1616387863
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs I tested this PR with https://github.com/NixOS/nixpkgs/pull/238154. It fails later when trying to fix up libgcc:

```
error: builder for '/nix/store/1x6pigz13vyfff2kk6lsxky40bav9hz1-x86_64-unknown-linux-gnu-stage-static-gcc-12.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/vhi4wfqhp96xpicyscaypndhqs47vj7n-coreutils-9.3/bin/install -c -m 644 unwind.h /nix/store/xbjdh7fl2qpwnqqkxkmjd7yj5g5vicqw-x86_64-unknown-linux-gnu-stage-static-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/include
       > /nix/store/g78qlpgav6p22wgfn7q3vww7r08i2afr-bash-5.2-p15/bin/bash ../../../gcc-12.3.0/libgcc/../mkinstalldirs /nix/store/xbjdh7fl2qpwnqqkxkmjd7yj5g5vicqw-x86_64-unknown-linux-gnu-stage-static-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/include
       > /nix/store/vhi4wfqhp96xpicyscaypndhqs47vj7n-coreutils-9.3/bin/install -c -m 644 ../../../gcc-12.3.0/libgcc/gcov.h /nix/store/xbjdh7fl2qpwnqqkxkmjd7yj5g5vicqw-x86_64-unknown-linux-gnu-stage-static-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/include
       > make[1]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libgcc'
       > Moving /nix/store/xbjdh7fl2qpwnqqkxkmjd7yj5g5vicqw-x86_64-unknown-linux-gnu-stage-static-gcc-12.3.0/x86_64-unknown-linux-gnu/lib/libgcc_s.so to /nix/store/bbgiv02iy84vw8zylr0pzgsvlqp62sh6-x86_64-unknown-linux-gnu-stage-static-gcc-12.3.0-lib/x86_64-unknown-linux-gnu/lib/libgcc_s.so
       > Moving /nix/store/xbjdh7fl2qpwnqqkxkmjd7yj5g5vicqw-x86_64-unknown-linux-gnu-stage-static-gcc-12.3.0/x86_64-unknown-linux-gnu/lib/libgcc_s.so.1 to /nix/store/bbgiv02iy84vw8zylr0pzgsvlqp62sh6-x86_64-unknown-linux-gnu-stage-static-gcc-12.3.0-lib/x86_64-unknown-linux-gnu/lib/libgcc_s.so.1
       > Removing empty /nix/store/xbjdh7fl2qpwnqqkxkmjd7yj5g5vicqw-x86_64-unknown-linux-gnu-stage-static-gcc-12.3.0/x86_64-unknown-linux-gnu/lib/ and (possibly) its parents
       > /nix/store/qr60k7sz61hvv2baadlfv5qjr8q7vlg6-builder.sh: line 243: type: install_name_tool: not found
       > preFixupLibGccPhase
       > mv: cannot stat '/nix/store/bbgiv02iy84vw8zylr0pzgsvlqp62sh6-x86_64-unknown-linux-gnu-stage-static-gcc-12.3.0-lib/lib/libgcc_s.so': No such file or directory
       For full logs, run 'nix-store -l /nix/store/1x6pigz13vyfff2kk6lsxky40bav9hz1-x86_64-unknown-linux-gnu-stage-static-gcc-12.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/fm17md82ic8wl69h1473qc4zqza4gh3l-glibc-x86_64-unknown-linux-gnu-2.37-8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bmbr2542vizhqdggqba3mbba1sjn72i5-x86_64-unknown-linux-gnu-stage-final-gcc-wrapper-12.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/azssfibjj588v4402s24f38j1pmsp404-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kc8r26cazx5fkixd2b1y2vkm0nsmnqml-bash-5.2-p15-x86_64-unknown-linux-gnu.drv' failed to build
```

`libgcc_s.so` is in `/nix/store/bbgiv02iy84vw8zylr0pzgsvlqp62sh6-x86_64-unknown-linux-gnu-stage-static-gcc-12.3.0-lib/x86_64-unknown-linux-gnu/lib`, note the extra `x86_64-unknown-linux-gnu`.
