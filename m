From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librsvg is nondeterministic: library and dynamic symbol order is unstable from build to build
Date: Sat, 23 Oct 2021 17:57:20 +0000
Message-ID: <142680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142680
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Attempt to rebuild a `librsvg` atom fails at comparison time:

```
$ nix build -f . librsvg --rebuild --keep-failed
note: keeping build directory '/tmp/nix-build-librsvg-2.52.0.drv-0'
error: derivation '/nix/store/hr18mwsyw99036wwbvd7pq60l65ap0na-librsvg-2.52.0.drv' may not be deterministic: output '/nix/store/mkfzligg4v64nxrcsrkfw0w04jiklnmx-librsvg-2.52.0' differs from '/nix/store/mkfzligg4v64nxrcsrkfw0w04jiklnmx-librsvg-2.52.0.check'
```

### Context

`diffoscope` says the only difference in library order in ELF file (and symbol inclusion order):

```diff
$ diffoscope '/nix/store/mkfzligg4v64nxrcsrkfw0w04jiklnmx-librsvg-2.52.0' '/nix/store/mkfzligg4v64nxrcsrkfw0w04jiklnmx-librsvg-2.52.0.check'
--- /nix/store/mkfzligg4v64nxrcsrkfw0w04jiklnmx-librsvg-2.52.0
+++ /nix/store/mkfzligg4v64nxrcsrkfw0w04jiklnmx-librsvg-2.52.0.check
│   --- /nix/store/mkfzligg4v64nxrcsrkfw0w04jiklnmx-librsvg-2.52.0/bin
├── +++ /nix/store/mkfzligg4v64nxrcsrkfw0w04jiklnmx-librsvg-2.52.0.check/bin
│ │   --- /nix/store/mkfzligg4v64nxrcsrkfw0w04jiklnmx-librsvg-2.52.0/bin/rsvg-convert
│ ├── +++ /nix/store/mkfzligg4v64nxrcsrkfw0w04jiklnmx-librsvg-2.52.0.check/bin/rsvg-convert
│ │ ├── readelf --wide --dynamic {}
│ │ │ @@ -1,26 +1,26 @@
│ │ │
│ │ │  Dynamic section at offset 0x5b6f38 contains 43 entries:
│ │ │    Tag        Type                         Name/Value
│ │ │ - 0x0000000000000001 (NEEDED)             Shared library: [libcairo-gobject.so.2]
│ │ │ - 0x0000000000000001 (NEEDED)             Shared library: [libgio-2.0.so.0]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libpangocairo-1.0.so.0]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libpango-1.0.so.0]
│ │ │ - 0x0000000000000001 (NEEDED)             Shared library: [libxml2.so.2]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libgdk_pixbuf-2.0.so.0]
│ │ │ - 0x0000000000000001 (NEEDED)             Shared library: [libgobject-2.0.so.0]
│ │ │ + 0x0000000000000001 (NEEDED)             Shared library: [libxml2.so.2]
│ │ │ + 0x0000000000000001 (NEEDED)             Shared library: [libcairo-gobject.so.2]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libcairo.so.2]
│ │ │ + 0x0000000000000001 (NEEDED)             Shared library: [libgio-2.0.so.0]
│ │ │ + 0x0000000000000001 (NEEDED)             Shared library: [libgobject-2.0.so.0]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libglib-2.0.so.0]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libdl.so.2]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [ld-linux-x86-64.so.2]
│ │ │ - 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/1pj0qrswyq0iyfa4xzqwppnfxszvh868-glib-2.70.0/lib:/nix/store/7fk8k8bd6sqxbavz5ip05mbfr94mc9z1-pango-1.48.10/lib:/nix/store/4y8mmbm89rqm6bim9xsyis77xjiyvgni-cairo-1.16.0/lib:/nix/store/jjl2npsfbcwbd80c1ap6ls40s7hak53s-libxml2-2.9.12/lib:/nix/store/7qbm5l1sj0gigbm2jxvsw4mdss2xapz2-gdk-pixbuf-2.42.6/lib:/nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib]
│ │ │ + 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/1pj0qrswyq0iyfa4xzqwppnfxszvh868-glib-2.70.0/lib:/nix/store/4y8mmbm89rqm6bim9xsyis77xjiyvgni-cairo-1.16.0/lib:/nix/store/7fk8k8bd6sqxbavz5ip05mbfr94mc9z1-pango-1.48.10/lib:/nix/store/7qbm5l1sj0gigbm2jxvsw4mdss2xapz2-gdk-pixbuf-2.42.6/lib:/nix/store/jjl2npsfbcwbd80c1ap6ls40s7hak53s-libxml2-2.9.12/lib:/nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib]
│ │ │   0x000000000000000c (INIT)               0xae000
│ │ │   0x000000000000000d (FINI)               0x396e34
│ │ │   0x0000000000000019 (INIT_ARRAY)         0x526e18
│ │ │   0x000000000000001b (INIT_ARRAYSZ)       16 (bytes)
│ │ │   0x000000000000001a (FINI_ARRAY)         0x526e28
│ │ │   0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
│ │ │   0x0000000000000004 (HASH)               0x3e8
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -1,78 +1,48 @@
│ │ │  /nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib/ld-linux-x86-64.so.2
│ │ │ -__gmon_start__
│ │ │ -cairo_destroy
│ │ │ -_ITM_deregisterTMCloneTable
│ │ │ -_ITM_registerTMCloneTable
```

Could it be that librsvg passes libraries in links against in non-deterministic order? (Maybe filesystem order?)

### Notify maintainers

@hedning
@jtojnar
@dasj19
@maxeaubrey

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: librsvg
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142680
