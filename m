From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 04 Mar 2024 20:26:27 +0000
Message-ID: <248547.rc1511751610@nixpkgs.nixlore.dev>
In-Reply-To: <248547.patch.99d35e593714@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.patch.99d35e593714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1511751610
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

> ldd does not pick up libraries from LD_FALLBACK_PATH, I tried and failed to figure out why exactly. Would be nice if somebody could help figuring out what needs to be changed there to make it work, so that this patch can be upstreamed to glibc.

This actually seems to work just fine for me. I had to slightly modify the previous snippet because some small things about cuda broke again: https://gist.github.com/SomeoneSerge/4dec41a7b7ff777fd202d048d5003a46

```console
$ nix build .#glibc-ld-fallback.bin -o glibc
$ nix build
$ ./glibc-bin/bin/ldd ./result/bin/saxpy
        linux-vdso.so.1 (0x0000ffffb427d000)
        libcuda.so => not found
        libcublas.so.12 => /nix/store/psy3m1hc0v4fv61il3bfy8w5wbhn9cf5-libcublas-12.2.5.6/lib/libcublas.so.12 (0x0000ffffacd40000)
...
        /nix/store/8wnqhn4i9gd9w07vcn78iss7z0dz9a6q-glibc-ldfallback-2.38-44/lib/ld-linux-aarch64.so.1 (0x0000ffffb4240000)
$ LD_FALLBACK_PATH=/usr/lib/aarch64-linux-gnu/tegra ./glibc-bin/bin/ldd ./result/bin/saxpy
        linux-vdso.so.1 (0x0000ffff84056000)
        libcuda.so => /usr/lib/aarch64-linux-gnu/tegra/libcuda.so (0x0000ffff829c0000)
        libcublas.so.12 => /nix/store/psy3m1hc0v4fv61il3bfy8w5wbhn9cf5-libcublas-12.2.5.6/lib/libcublas.so.12 (0x0000ffff7b4c0000)
...
        /nix/store/8wnqhn4i9gd9w07vcn78iss7z0dz9a6q-glibc-ldfallback-2.38-44/lib/ld-linux-aarch64.so.1 (0x0000ffff84019000)
        libnvrm_gpu.so => /usr/lib/aarch64-linux-gnu/tegra/libnvrm_gpu.so (0x0000ffff5c660000)
        libnvrm_mem.so => /usr/lib/aarch64-linux-gnu/tegra/libnvrm_mem.so (0x0000ffff5c640000)
        libnvrm_sync.so => /usr/lib/aarch64-linux-gnu/tegra/libnvrm_sync.so (0x0000ffff5c620000)
        libnvrm_host1x.so => /usr/lib/aarch64-linux-gnu/tegra/libnvrm_host1x.so (0x0000ffff5c5f0000)
        libnvos.so => /usr/lib/aarch64-linux-gnu/tegra/libnvos.so (0x0000ffff5c5c0000)
        libnvsocsys.so => /usr/lib/aarch64-linux-gnu/tegra/libnvsocsys.so (0x0000ffff5c5a0000)
        libnvsciipc.so => /usr/lib/aarch64-linux-gnu/tegra/libnvsciipc.so (0x0000ffff5c570000)
        libnvrm_chip.so => /usr/lib/aarch64-linux-gnu/tegra/libnvrm_chip.so (0x0000ffff5c550000)
```

Are you sure you used both `ld-linux.so` and `ldd` from the patched glibc?
