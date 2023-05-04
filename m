From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Package rpmtools
Date: Thu, 04 May 2023 23:36:30 +0000
Message-ID: <227334.c1535529365@nixpkgs.nixlore.dev>
In-Reply-To: <227334@nixpkgs.nixlore.dev>
References: <227334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227334#issuecomment-1535529365
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed one reverse failure https://github.com/NixOS/nixpkgs/pull/230019

```
error: builder for '/nix/store/3gwyqwb3xpbwamj0266v61b851mzj8j8-diamond_3_10-base_x64-111-2-x86_64-linux.rpm.drv' failed with exit code 1;
       last 10 log lines:
       > ***
       > Unfortunately, we cannot download file diamond_3_10-base_x64-111-2-x86_64-linux.rpm automatically.
       > Please go to http://www.latticesemi.com/view_document?document_id=52180 to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 diamond_3_10-base_x64-111-2-x86_64-linux.rpm
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/diamond_3_10-base_x64-111-2-x86_64-linux.rpm
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/3gwyqwb3xpbwamj0266v61b851mzj8j8-diamond_3_10-base_x64-111-2-x86_64-linux.rpm.drv'.
error: 1 dependencies of derivation '/nix/store/8y7h2rsxmjmnp92xsypvbsz98jf2hc8n-diamond-3.10.drv' failed to build
error: builder for '/nix/store/03b19z5ikx98s6w2yr21c0s496rfr1h1-hqplayerd-4.34.0-100sse42.fc36.x86_64.rpm.drv' failed with exit code 1;
       last 10 log lines:
       > Warning: Problem : HTTP error. Will retry in 1 seconds. 3 retries left.
       >   0   518    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 500
       > Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
       >   0   518    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 500
       > Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retries left.
       >   0   518    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 500
       > error: cannot download hqplayerd-4.34.0-100sse42.fc36.x86_64.rpm from any mirror
       For full logs, run 'nix log /nix/store/03b19z5ikx98s6w2yr21c0s496rfr1h1-hqplayerd-4.34.0-100sse42.fc36.x86_64.rpm.drv'.
error: 1 dependencies of derivation '/nix/store/ivbyrd0j52rlqbj9fsii8q9y8gp1nlnc-hqplayerd-4.34.0-100sse42.drv' failed to build
error: builder for '/nix/store/6by07yb30s66gfx6a702mlqxidzrmb6y-nice-dcv-client-2021.2.3797-1.drv' failed with exit code 1;
       last 10 log lines:
       > error: auto-patchelf could not satisfy dependency libcrypto.so.1.1 wanted by /nix/store/4q3ydjaj022cf7gv91g381pma3nznksq-nice-dcv-client-2021.2.3797-1/lib/dcvviewer/sasl2/libdigestmd5.so
       > error: auto-patchelf could not satisfy dependency libcrypto.so.1.1 wanted by /nix/store/4q3ydjaj022cf7gv91g381pma3nznksq-nice-dcv-client-2021.2.3797-1/lib/dcvviewer/sasl2/libotp.so
       > error: auto-patchelf could not satisfy dependency libcrypto.so.1.1 wanted by /nix/store/4q3ydjaj022cf7gv91g381pma3nznksq-nice-dcv-client-2021.2.3797-1/lib/dcvviewer/sasl2/libscram.so
       > error: auto-patchelf could not satisfy dependency libssl.so.1.1 wanted by /nix/store/4q3ydjaj022cf7gv91g381pma3nznksq-nice-dcv-client-2021.2.3797-1/lib/dcvviewer/gio/modules/libgioopenssl.so
       > error: auto-patchelf could not satisfy dependency libcrypto.so.1.1 wanted by /nix/store/4q3ydjaj022cf7gv91g381pma3nznksq-nice-dcv-client-2021.2.3797-1/lib/dcvviewer/gio/modules/libgioopenssl.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       > /nix/store/pgf87rgkzdbqhhsddpligy8xiwar63w8-stdenv-linux/setup: line 79: pop_var_context: head of shell_variables not a function context
       > /nix/store/pgf87rgkzdbqhhsddpligy8xiwar63w8-stdenv-linux/setup: line 1457: pop_var_context: head of shell_variables not a function context
       > /nix/store/pgf87rgkzdbqhhsddpligy8xiwar63w8-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/6by07yb30s66gfx6a702mlqxidzrmb6y-nice-dcv-client-2021.2.3797-1.drv'.
error: builder for '/nix/store/wk68dflx3w3xk5xkpdz5i4ws65r67gqk-clmagma-1.3.0.drv' failed with exit code 2;
       last 10 log lines:
       > ssyt21.f:149:55:
       >
       >   149 |       REAL               ANORM, ULP, UNFL, VSAVE, WNORM
       >       |                                                       ^
       > note: 'wnorm' was declared here
       > ar cr liblapacktest.a zbdt01.o zget22.o zhet21.o zhst01.o zunt01.o zqrt02.o zlarfy.o zstt21.o cbdt01.o cget22.o chet21.o chst01.o cunt01.o cqrt02.o clarfy.o cstt21.o dbdt01.o dget22.o dsyt21.o dhst01.o dort01.o dqrt02.o dlarfy.o dstt21.o sbdt01.o sget22.o ssyt21.o shst01.o sort01.o sqrt02.o slarfy.o sstt21.o
       > ranlib liblapacktest.a
       > make[2]: Leaving directory '/build/clmagma-1.3.0/testing/lin'
       > make[1]: Leaving directory '/build/clmagma-1.3.0/testing'
       > make: *** [Makefile:32: test] Error 2
       For full logs, run 'nix log /nix/store/wk68dflx3w3xk5xkpdz5i4ws65r67gqk-clmagma-1.3.0.drv'.
building '/nix/store/y4iilpyz1swsr9nyai84a1iq64j16yfv-python3.11-osc-1.0.0b1.drv'...
building '/nix/store/9mzl20z6sll9ljnd48xfkd7y1pnf9r8b-python3.11-rpmlint-2.4.0.drv'...
error: 4 dependencies of derivation '/nix/store/pwglza0im6yfpgrgwz2fxxpx359fwhc4-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5yn1hi3847m6311fvlqhd3l1g16vqn4p-review-shell.drv' failed to build
4 packages failed to build:
clmagma hqplayerd lattice-diamond nice-dcv-client
```
