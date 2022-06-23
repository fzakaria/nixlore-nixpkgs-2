From: "alekseysidorov" <alekseysidorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.aarch64-multiplatform.gcc` is broken on `aarch64-darwin`
Date: Thu, 23 Jun 2022 08:14:23 +0000
Message-ID: <137877.c1164097735@nixpkgs.nixlore.dev>
In-Reply-To: <137877@nixpkgs.nixlore.dev>
References: <137877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137877#issuecomment-1164097735
X-GitHub-Login: alekseysidorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I also tried to override the GCC derivation:
```
  gcc = super.lowPrio (super.wrapCC (super.gcc.cc.overrideAttrs (old: {
        ENABLE_DARWIN_AT_RPATH_TRUE = "#";
        ENABLE_DARWIN_AT_RPATH = "no";
      })));
```
And GCC successfully built, but when I tried to create a docker image I'd got an error:
```
Creating layer 1 from paths: ['/nix/store/h1lbygjcrz6xyvfbd8hg8q0cpdymibml-musl-x86_64-unknown-linux-musl-1.2.3']
Traceback (most recent call last):
  File "/nix/store/f7z6gw9zd5xzrylh7z2ww97rdhf7farx-stream", line 392, in <module>
    main()
  File "/nix/store/f7z6gw9zd5xzrylh7z2ww97rdhf7farx-stream", line 340, in main
    info = add_layer_dir(tar, store_layer, store_dir, mtime=mtime)
  File "/nix/store/f7z6gw9zd5xzrylh7z2ww97rdhf7farx-stream", line 232, in add_layer_dir
    archive_paths_to(
  File "/nix/store/f7z6gw9zd5xzrylh7z2ww97rdhf7farx-stream", line 94, in archive_paths_to
    ti = append_root(tar.gettarinfo(filename))
  File "/nix/store/pxlg0drlwxb367agwf121i9rjwmahnsw-python3-3.9.13/lib/python3.9/tarfile.py", line 1879, in gettarinfo
    linkname = os.readlink(name)
PermissionError: [Errno 13] Permission denied: '/nix/store/h1lbygjcrz6xyvfbd8hg8q0cpdymibml-musl-x86_64-unknown-linux-musl-1.2.3/lib/ld-musl-x86_64.so.1'
error: builder for '/nix/store/i278zncbikcd9cqb1pj8lfhqb9rjsb67-post_meeting_api.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       >     main()
       >   File "/nix/store/f7z6gw9zd5xzrylh7z2ww97rdhf7farx-stream", line 340, in main
       >     info = add_layer_dir(tar, store_layer, store_dir, mtime=mtime)
       >   File "/nix/store/f7z6gw9zd5xzrylh7z2ww97rdhf7farx-stream", line 232, in add_layer_dir
       >     archive_paths_to(
       >   File "/nix/store/f7z6gw9zd5xzrylh7z2ww97rdhf7farx-stream", line 94, in archive_paths_to
       >     ti = append_root(tar.gettarinfo(filename))
       >   File "/nix/store/pxlg0drlwxb367agwf121i9rjwmahnsw-python3-3.9.13/lib/python3.9/tarfile.py", line 1879, in gettarinfo
       >     linkname = os.readlink(name)
       > PermissionError: [Errno 13] Permission denied: '/nix/store/h1lbygjcrz6xyvfbd8hg8q0cpdymibml-musl-x86_64-unknown-linux-musl-1.2.3/lib/ld-musl-x86_64.so.1'
       For full logs, run 'nix log /nix/store/i278zncbikcd9cqb1pj8lfhqb9rjsb67-post_meeting_api.tar.gz.drv'.
```
It seems that the GCC produces broken `/nix/store/h1lbygjcrz6xyvfbd8hg8q0cpdymibml-musl-x86_64-unknown-linux-musl-1.2.3/lib/ld-musl-x86_64.so.1` link.
```
ls -la /nix/store/h1lbygjcrz6xyvfbd8hg8q0cpdymibml-musl-x86_64-unknown-linux-musl-1.2.3/lib/                                                                                                   aleksey@hunkybook
total 7552
dr-xr-xr-x  19 root  wheel      608 Jan  1  1970 .
dr-xr-xr-x   4 root  wheel      128 Jan  1  1970 ..
-r--r--r--   1 root  wheel     4992 Jan  1  1970 Scrt1.o
-r--r--r--   1 root  wheel     4992 Jan  1  1970 crt1.o
-r--r--r--   1 root  wheel     2856 Jan  1  1970 crti.o
-r--r--r--   1 root  wheel     2800 Jan  1  1970 crtn.o

ls: /nix/store/h1lbygjcrz6xyvfbd8hg8q0cpdymibml-musl-x86_64-unknown-linux-musl-1.2.3/lib//ld-musl-x86_64.so.1: Permission denied
lrwx------   1 root  wheel        7 Jan  1  1970 ld-musl-x86_64.so.1
-r--r--r--   1 root  wheel  2992102 Jan  1  1970 libc.a
lrwxr-xr-x   1 root  wheel        7 Jan  1  1970 libc.musl-x86_64.so.1 -> libc.so
-r-xr-xr-x   1 root  wheel   799120 Jan  1  1970 libc.so
-r--r--r--   1 root  wheel        8 Jan  1  1970 libcrypt.a
-r--r--r--   1 root  wheel        8 Jan  1  1970 libdl.a
-r--r--r--   1 root  wheel        8 Jan  1  1970 libm.a
-r--r--r--   1 root  wheel        8 Jan  1  1970 libpthread.a
-r--r--r--   1 root  wheel        8 Jan  1  1970 libresolv.a
-r--r--r--   1 root  wheel        8 Jan  1  1970 librt.a
-r--r--r--   1 root  wheel        8 Jan  1  1970 libutil.a
-r--r--r--   1 root  wheel        8 Jan  1  1970 libxnet.a
-r--r--r--   1 root  wheel     9552 Jan  1  1970 rcrt1.o
```
By the way, If I set `useLLVM = true` on `musl` libc then I can compile and pack to docker `pkgs.hello`. But this approach doesn't work with Rust.
