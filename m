From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cython: restrict patch to python versions where the API exists
Date: Fri, 28 Oct 2022 22:42:40 +0000
Message-ID: <198302.c1295583818@nixpkgs.nixlore.dev>
In-Reply-To: <198302@nixpkgs.nixlore.dev>
References: <198302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198302#issuecomment-1295583818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build:

```
gcc -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/jwg037i9jji90ap1112wd5hb5f4lg9iy-libxcrypt-4.4.28/include -fPIC -I./cypari2 -I/nix/store/rhqyzfxyk43gmr4yz1w9b7b8h2mz4r4m-python3.11-cysignals-1.11.2/lib/python3.11/site-packages/cysignals -I/nix/store/zy158n41isy1l8asc4q6kgz4bj255py8-pari-2.13.4/include -I/nix/store/s2q0x350276vgsqls8ws317kcrdii2xk-python3-3.11.0/include/python3.11 -c cypari2/convert.c -o build/temp.linux-x86_64-cpython-311/cypari2/convert.o
cypari2/convert.c: In function ‘__pyx_f_7cypari2_7convert_PyLong_FromINT’:
cypari2/convert.c:3395:21: error: lvalue required as unary ‘&’ operand
 3395 |   __pyx_v_sizeptr = &Py_SIZE(((PyObject *)__pyx_v_x));
      |                     ^
error: command '/nix/store/mjfccdxzpb87wa4pz56fkv6l63pw9in4-gcc-wrapper-11.3.0/bin/gcc' failed with exit code 1
error: builder for '/nix/store/g5ibxzw5d297q3n36qrvgv2n5zw1lsff-python3.11-cypari2-2.1.2.drv' failed with exit code 1;
```
