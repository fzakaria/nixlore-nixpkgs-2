From: "coderfromhere" <coderfromhere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdc++.so.6 from GCC requires GLIBC_2.33 but gets linked with glibc-2.32
Date: Mon, 01 Nov 2021 11:51:46 +0000
Message-ID: <138821.c956168060@nixpkgs.nixlore.dev>
In-Reply-To: <138821@nixpkgs.nixlore.dev>
References: <138821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138821#issuecomment-956168060
X-GitHub-Login: coderfromhere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How was this fixed? I don't use home-manager and I hven't installed anything with nix-env, still I'm getting the same `GLIBC_2.33 not found` error on my pure nix builds:
```
nix-build: /nix/store/jsp3h3wpzc842j0rz61m5ly71ak6qgdn-glibc-2.32-54/lib/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/7fv9v6mnlkb4ddf9kz1snknbvbfbcbx0-gcc-10.3.0-lib/lib/libstdc++.so.6)
make: *** [Makefile:113: build] Error 1
```

UPD: I've found the issue. My Nix shell was using the `LD_LIBRARY_PATH` hack explained in https://nixos.wiki/wiki/Packaging/Quirks_and_Caveats under the section `ImportError: libstdc++.so.6: cannot open shared object file: No such file` to fix certain issues with discoverability in interpreted langauges, and this was causing the above GLIBC_2.33 exception. Everything works if I remove the `LD_LIBRARY_PATH` fixed prefix.
