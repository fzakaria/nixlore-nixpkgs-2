From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_make-symlinks-relative:_fix_no_such_file_or_dir?= =?utf-8?q?ectory_if_output_is_cr=E2=80=A6?=
Date: Fri, 09 Dec 2022 07:05:58 +0000
Message-ID: <204692.c1343933940@nixpkgs.nixlore.dev>
In-Reply-To: <204692@nixpkgs.nixlore.dev>
References: <204692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204692#issuecomment-1343933940
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also tested with

```
nix build ".#bzip2^*"
...
bzip2> rewriting symlink /nix/store/8dvdlr36j65b684ba1r160pdya6i329f-bzip2-1.0.8/lib/libbz2.so.1.0 to be relative to /nix/store/8dvdlr36j65b684ba1r160pdya6i329f-bzip2-1.0.8

$ \ls -l ./result/lib
total 43
-r-xr-xr-x  2 root root   946  1. 1.  1970 libbz2.la
lrwxrwxrwx 67 root root    15  1. 1.  1970 libbz2.so -> libbz2.so.1.0.8
lrwxrwxrwx 67 root root    15  1. 1.  1970 libbz2.so.1 -> libbz2.so.1.0.8
lrwxrwxrwx 67 root root    15  1. 1.  1970 libbz2.so.1.0 -> libbz2.so.1.0.8
-r-xr-xr-x  2 root root 79072  1. 1.  1970 libbz2.so.1.0.8
```

with `dontRewriteSymlinks = true;`
```
$ \ls -l ./result/lib
total 51
-r-xr-xr-x  2 root root   946  1. 1.  1970 libbz2.la
lrwxrwxrwx 69 root root    15  1. 1.  1970 libbz2.so -> libbz2.so.1.0.8
lrwxrwxrwx 69 root root    15  1. 1.  1970 libbz2.so.1 -> libbz2.so.1.0.8
lrwxrwxrwx  2 root root    75  1. 1.  1970 libbz2.so.1.0 -> /nix/store/fd3jygv5iflmdflkwr9g0gwg79v7r65q-bzip2-1.0.8/lib/libbz2.so.1.0.8
-r-xr-xr-x  2 root root 78232  1. 1.  1970 libbz2.so.1.0.8
```
