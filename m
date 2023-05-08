From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-headers: 2023.02.06 -> 2023.04.17
Date: Mon, 08 May 2023 23:02:50 +0000
Message-ID: <227168.c1539171566@nixpkgs.nixlore.dev>
In-Reply-To: <227168@nixpkgs.nixlore.dev>
References: <227168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227168#issuecomment-1539171566
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 040f19b5cd7c5e45f481a6ca2af09d4346028723 `opencl-headers: 2023.02.06 -> 2023.04.17` broke `ocl-icd` in `staging`:

```
$ nix build --no-link -f. -L ocl-icd
...
ocl-icd> In file included from /nix/store/s5381888f2zv6ci1j5ndjnkcqfpanv86-opencl-headers-2023.04.17/include/CL/opencl.h:26,
ocl-icd>                  from ocl_icd_loader.c:49:
ocl-icd> ocl_icd_loader.c:895:3: error: expected identifier before numeric constant
ocl-icd>   895 |   CL_ICDL_OCL_VERSION=1,
ocl-icd>       |   ^~~~~~~~~~~~~~~~~~~
ocl-icd> ocl_icd_loader.c:899:3: error: redefinition of typedef 'cl_icdl_info' with different type
ocl-icd>   899 | } cl_icdl_info;
ocl-icd>       |   ^~~~~~~~~~~~
```
