From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootstrap linux mixes crt1 from bootstrap libc and libc.so.6 from new libc, sometimes fails linking
Date: Thu, 03 Feb 2022 21:25:35 +0000
Message-ID: <158042.c1029416557@nixpkgs.nixlore.dev>
In-Reply-To: <158042@nixpkgs.nixlore.dev>
References: <158042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158042#issuecomment-1029416557
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it happens mechanically because `-B` and `-L` options go in wrong order:

- `-B` goes "old libc", then "new new libc" (affects `crt1.o` lookup)
- `-L` goes "new libc", then "old libc" (affects `libc.so` lookup)

```
expand-response-params> extra flags before to /nix/store/i3ibpx67yncp4w4mpkf5pwvjjsd0aqln-bootstrap-tools/bin/gcc:
expand-response-params>   -O2
expand-response-params>   -D_FORTIFY_SOURCE=2
expand-response-params>   -fstack-protector-strong
expand-response-params>   --param
expand-response-params>   ssp-buffer-size=4
expand-response-params>   -fno-strict-overflow
expand-response-params>   -Wformat
expand-response-params>   -Wformat-security
expand-response-params>   -Werror=format-security
expand-response-params>   -fPIC
expand-response-params>   -Wl\,-dynamic-linker=/nix/store/bf7l4af8rrfy1s17af4j2az0khlp5rw0-glibc-2.35/lib/ld-linux-x86-64.so.2
expand-response-params> original flags to /nix/store/i3ibpx67yncp4w4mpkf5pwvjjsd0aqln-bootstrap-tools/bin/gcc:
expand-response-params>   -std=c99
expand-response-params>   -O3
expand-response-params>   -o
expand-response-params>   expand-response-params
expand-response-params>   expand-response-params.c
expand-response-params>   -Wl\,--verbose
expand-response-params> extra flags after to /nix/store/i3ibpx67yncp4w4mpkf5pwvjjsd0aqln-bootstrap-tools/bin/gcc:
expand-response-params>   -B/nix/store/i3ibpx67yncp4w4mpkf5pwvjjsd0aqln-bootstrap-tools/lib
expand-response-params>   -B/nix/store/bf7l4af8rrfy1s17af4j2az0khlp5rw0-glibc-2.35/lib/
expand-response-params>   -idirafter
expand-response-params>   /nix/store/3cmdhd36l2cqm484l381hz8z0nmq35fy-glibc-2.35-dev/include
expand-response-params>   -idirafter
expand-response-params>   /nix/store/i3ibpx67yncp4w4mpkf5pwvjjsd0aqln-bootstrap-tools/lib/gcc/x86_64-unknown-linux-gnu/8.3.0/include-fixed
expand-response-params>   -B/nix/store/pq1sjlnlg3jx7jcnlyjmazhm3in5nh5f-bootstrap-stage3-gcc-wrapper-/bin/
expand-response-params>   -frandom-seed=w18da4hqv9
expand-response-params>   -Wl\,-rpath
expand-response-params>   -Wl\,/nix/store/w18da4hqv9nlcxn0pyvmx58ilgdy196p-expand-response-params/lib64
expand-response-params>   -Wl\,-rpath
expand-response-params>   -Wl\,/nix/store/w18da4hqv9nlcxn0pyvmx58ilgdy196p-expand-response-params/lib
expand-response-params>   -L/nix/store/bf7l4af8rrfy1s17af4j2az0khlp5rw0-glibc-2.35/lib
expand-response-params>   -L/nix/store/i3ibpx67yncp4w4mpkf5pwvjjsd0aqln-bootstrap-tools/lib
```
