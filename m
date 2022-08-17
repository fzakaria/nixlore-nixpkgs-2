From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: mesonFlags: specify more targetPrefix'd binaries
Date: Wed, 17 Aug 2022 06:40:41 +0000
Message-ID: <183507.c1217525613@nixpkgs.nixlore.dev>
In-Reply-To: <183507@nixpkgs.nixlore.dev>
References: <183507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183507#issuecomment-1217525613
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9f309c8792577a16b319956ad92a2df2ae9aa4f1 ("stdenv: mesonFlags: use canExecute in needs_exe_wrapper") broke `pkgsStatic.glib`:

```
FAILED: glib/tests/getpwuid-preload.so
x86_64-unknown-linux-musl-gcc  -o glib/tests/getpwuid-preload.so glib/tests/getpwuid-preload.so.p/getpwuid-preload.c.o -Wl,--as-needed -Wl,--no-undefined -shared -fPIC -Wl,--start-group -Wl,-soname,getpwuid-preload.so -Wl,--end-group
/nix/store/cja158bhs3cplv0w8zdib822524rwqw9-x86_64-unknown-linux-musl-binutils-2.38/bin/x86_64-unknown-linux-musl-ld: /nix/store/vn93aipraqpva34gz3y9vzjfw3kzdyac-x86_64-unknown-linux-musl-stage-final-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-musl/11.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
/nix/store/cja158bhs3cplv0w8zdib822524rwqw9-x86_64-unknown-linux-musl-binutils-2.38/bin/x86_64-unknown-linux-musl-ld: failed to set dynamic section sizes: bad value
collect2: error: ld returned 1 exit status
```
