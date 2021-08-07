From: "luhuaei" <luhuaei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termpdfpy is broken
Date: Sat, 07 Aug 2021 07:14:26 +0000
Message-ID: <126384.c894617525@nixpkgs.nixlore.dev>
In-Reply-To: <126384@nixpkgs.nixlore.dev>
References: <126384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126384#issuecomment-894617525
X-GitHub-Login: luhuaei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I found the nixpkgs installed  `.so` file lost some library.
```
ldd result/lib/python3.9/site-packages/fitz/_fitz.cpython-39-x86_64-linux-gnu.so 
        linux-vdso.so.1 (0x00007ffff597e000)
        libc.so.6 => /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/libc.so.6 (0x00007fc9c8cf0000)
        /nix/store/j5p0j1w27aqdzncpw73k95byvhh5prw2-glibc-2.33-47/lib64/ld-linux-x86-64.so.2 (0x00007fc9cb1ed000)
```

Same time, I download a pymupdf package from [archlinux repo](https://archlinux.org/packages/community/x86_64/python-pymupdf/) found
```
ldd _fitz.cpython-39-x86_64-linux-gnu.so 
        linux-vdso.so.1 (0x00007ffd673ea000)
        libjbig2dec.so.0 => not found
        libopenjp2.so.7 => not found
        libjpeg.so.8 => not found
        libfreetype.so.6 => not found
        libgumbo.so.1 => not found
        libpthread.so.0 => /nix/store/j5p0j1w27aqdzncpw73k95byvhh5prw2-glibc-2.33-47/lib/libpthread.so.0 (0x00007fcd96856000)
        libc.so.6 => /nix/store/j5p0j1w27aqdzncpw73k95byvhh5prw2-glibc-2.33-47/lib/libc.so.6 (0x00007fcd96691000)
        /nix/store/j5p0j1w27aqdzncpw73k95byvhh5prw2-glibc-2.33-47/lib64/ld-linux-x86-64.so.2 (0x00007fcd98ba8000)
```

Maybe our missing some dependencies linker.
