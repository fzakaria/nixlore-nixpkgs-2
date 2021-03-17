From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 17 Mar 2021 12:33:43 +0000
Message-ID: <105026.c801045856@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-801045856
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the rebase seems to have broken some dependency of ripgrep. have to build llvm now, than I can try if I can fix it.
> 
> ```
> builder for '/nix/store/1qars00ss65qhwlb4fsgm7khv9v81xbj-python3.8-lxml-4.6.2.drv' failed with exit code 1; last 10 log lines:
>   running build_ext
>   building 'lxml.etree' extension
>   creating build/temp.macosx-10.6-arm64-3.8
>   creating build/temp.macosx-10.6-arm64-3.8/src
>   creating build/temp.macosx-10.6-arm64-3.8/src/lxml
>   clang -fno-strict-aliasing -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -DCYTHON_CLINE_IN_TRACEBACK=0 -Isrc/lxml -Isrc/lxml/includes -I/nix/store/0n8sr17bs43qz1z1p5h7kfy1510jfqlf-libxml2-2.9.10-dev/include/libxml2 -I/nix/store/fhp30i04dm6iwd7a5hg6lxd4q0fd1hnd-libxslt-1.1.34-dev/include -Isrc -I/nix/store/m1a4h3ml82nqyy1ahnn34f1zsmw9ry6d-python3-3.8.8/include/python3.8 -c src/lxml/etree.c -o build/temp.macosx-10.6-arm64-3.8/src/lxml/etree.o -w -flat_namespace
>   clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.10/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.19/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.34.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1j/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.10/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.19/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.34.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1j/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib build/temp.macosx-10.6-arm64-3.8/src/lxml/etree.o -L/nix/store/3sjdsnar3n2cdb5q8d0hqizjxpvyks9y-libxml2-2.9.10/lib -L/nix/store/nn0y5m2hz7hch7afxmhmzy8lzlmdcs38-libxslt-1.1.34/lib -L/nix/store/m1a4h3ml82nqyy1ahnn34f1zsmw9ry6d-python3-3.8.8/lib -lxslt -lexslt -lxml2 -lz -lm -o build/lib.macosx-10.6-arm64-3.8/lxml/etree.cpython-38-darwin.so -isysroot 
>   clang-11: error: no such file or directory: 'aarch64-apple-darwin'
>   clang-11: warning: no such sysroot directory: '-target' [-Wmissing-sysroot]
>   error: command 'clang' failed with exit status 1
> ```

This is also on staging-next (see https://github.com/NixOS/nixpkgs/pull/115435#issuecomment-800919613). If you fix it, that'd really help.

It looks like it's trying to pass `-isysroot` to a path returned by `xcrun`. https://github.com/lxml/lxml/blob/e986a9cb5d54827c59aefa8803bc90954d67221e/setupinfo.py#L124.
