From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Tue, 12 Jul 2022 20:03:55 +0000
Message-ID: <177579.r1036394676@nixpkgs.nixlore.dev>
In-Reply-To: <177579@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#pullrequestreview-1036394676
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I got around to testing this, but in general it seems like some work is needed:

Logs of building reverse dependencies
```
error: builder for '/nix/store/bk04ngjy9s84fgib3x5aqsdwzfhps0jq-gnat-9.3.0.drv' failed with exit code 77;
       last 10 log lines:
       > checking for libitm support... yes
       > checking for libsanitizer support... yes
       > checking for libvtv support... yes
       > checking for libhsail-rt support... yes
       > checking for libphobos support... yes
       > checking for x86_64-unknown-linux-gnu-gcc... gcc
       > checking whether the C compiler works... no
       > configure: error: in `/build/build':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details
       For full logs, run 'nix log /nix/store/bk04ngjy9s84fgib3x5aqsdwzfhps0jq-gnat-9.3.0.drv'.
error: builder for '/nix/store/2limig9gj7akjb645326vfr9yrn46sm8-gnat-6.5.0.drv' failed with exit code 77;
       last 10 log lines:
       > checking for libcilkrts support... yes
       > checking for libitm support... yes
       > checking for libsanitizer support... yes
       > checking for libvtv support... yes
       > checking for libmpx support... yes
       > checking for x86_64-unknown-linux-gnu-gcc... gcc
       > checking for C compiler default output file name...
       > configure: error: in `/build/build':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details.
       For full logs, run 'nix log /nix/store/2limig9gj7akjb645326vfr9yrn46sm8-gnat-6.5.0.drv'.
error: builder for '/nix/store/35qdwxz9psc3nmqrfjydsnlqb0nn4sy2-gnat-11.3.0.drv' failed with exit code 77;
       last 10 log lines:
       > checking for libitm support... yes
       > checking for libsanitizer support... yes
       > checking for libvtv support... yes
       > checking for libhsail-rt support... yes
       > checking for libphobos support... yes
       > checking for x86_64-unknown-linux-gnu-gcc... gcc
       > checking whether the C compiler works... no
       > configure: error: in `/build/build':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details
       For full logs, run 'nix log /nix/store/35qdwxz9psc3nmqrfjydsnlqb0nn4sy2-gnat-11.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/phcpfk16i1l0jj0p6vsdmasp7v4g20j2-gnat-wrapper-11.3.0.drv' failed to build
error: builder for '/nix/store/vpar5zx7psm6hjwcfz0s5mbz3izblwhv-gnat-12.1.0.drv' failed with exit code 77;
       last 10 log lines:
       > checking for libatomic support... yes
       > checking for libitm support... yes
       > checking for libsanitizer support... yes
       > checking for libvtv support... yes
       > checking for libphobos support... yes
       > checking for x86_64-unknown-linux-gnu-gcc... gcc
       > checking whether the C compiler works... no
       > configure: error: in `/build/build':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details
       For full logs, run 'nix log /nix/store/vpar5zx7psm6hjwcfz0s5mbz3izblwhv-gnat-12.1.0.drv'.
```
Am I doing something wrong here? I did this: `nix build .#gnatboot .#gnat6 .#gnat9 .#gprbuild .#xmlada .#coreboot-toolchain.arm .#ghdl-mcode --keep-going --max-jobs 2` where I hand-picked some random things from the ofborg eval list that seemed relevant.
