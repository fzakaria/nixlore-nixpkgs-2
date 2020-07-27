From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BLAS/LAPACK switching mechanism does not work
Date: Mon, 27 Jul 2020 14:14:32 +0000
Message-ID: <93977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93977
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There is a feature introduced in https://github.com/NixOS/nixpkgs/pull/83888 to select BLAS/LAPACK implementation globally. According to the documentation (https://github.com/NixOS/nixpkgs/blob/master/doc/using/overlays.xml#L188), the implementation can be selected by using the following overlay:
```
self: super:
{
  blas = super.blas.override {
    blasProvider = self.mkl;
  }
  lapack = super.lapack.override {
    lapackProvider = self.mkl;
  }
}
```
When selected MKL as implementation, the default implementation is considered as MKL and linked for armadillo (did not check other BLAS/LAPACK user packages):
```
$ nix-shell -p armadillo

these derivations will be built:
  /nix/store/wfx9fn6dc0chf5lz5yr5s1ha2dxjz7lj-armadillo-9.900.1.drv
building '/nix/store/wfx9fn6dc0chf5lz5yr5s1ha2dxjz7lj-armadillo-9.900.1.drv'...
...
-- Found MKL libraries: /nix/store/7rj6swqgcs280j8g0hg24ggnm6skw46z-blas-3/lib/libmkl_rt.so
...
checking for references to /tmp/nix-build-armadillo-9.900.1.drv-0/ in /nix/store/v2zif8wfhh4dvh6y99qa7p34yhpkbbvg-armadillo-9.900.1...

[nix-shell:~/work/nixpkgs]$ ldd /nix/store/v2zif8wfhh4dvh6y99qa7p34yhpkbbvg-armadillo-9.900.1/lib/libarmadillo.so
        linux-vdso.so.1 (0x00007ffff7fd2000)
        libblas.so.3 => /nix/store/7rj6swqgcs280j8g0hg24ggnm6skw46z-blas-3/lib/libblas.so.3 (0x00007ffff77f2000)
        libhdf5.so.103 => /nix/store/fk34l3hyi3mnw077xmhx4scc65x6ap7a-hdf5-1.10.6/lib/libhdf5.so.103 (0x00007ffff742c000)
        libz.so.1 => /nix/store/5x6l9xm5dp6v113dpfv673qvhwjyb7p5-zlib-1.2.11/lib/libz.so.1 (0x00007ffff740f000)
        libdl.so.2 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libdl.so.2 (0x00007ffff740a000)
        libsuperlu.so.5 => /nix/store/yp5nkx522v85sa5bj6ynrpi8jgdzhhh3-superlu-5.2.1/lib/libsuperlu.so.5 (0x00007ffff7385000)
        libstdc++.so.6 => /export/home/release/devtools/devtools-4fdcdea5/lib64/libstdc++.so.6 (0x00007ffff6fa9000)
        libm.so.6 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libm.so.6 (0x00007ffff6e69000)
        libgcc_s.so.1 => /export/home/release/devtools/devtools-4fdcdea5/lib64/libgcc_s.so.1 (0x00007ffff6c51000)
        libc.so.6 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libc.so.6 (0x00007ffff6a92000)
        /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007ffff7fd4000)
        libpthread.so.0 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libpthread.so.0 (0x00007ffff6a71000)
```
Looks like blas package is guilty for this:
```
  ln -s $out/lib/libblas${canonicalExtension} $out/lib/libmkl_rt${stdenv.hostPlatform.extensions.sharedLibrary}
```
**To Reproduce**
Steps to reproduce the behavior:
1. Set up overlay to reference MKL (make sure unfree packages are allowed)
```
self: super:
{
  blas = super.blas.override {
    blasProvider = self.mkl;
  }
  lapack = super.lapack.override {
    lapackProvider = self.mkl;
  }
}
```
2. Build e.g. armadillo package (or spawn a nix-shell with that package)
```
$ nix-shell -p armadillo
```
3. Identify that blas-3 is interpreted as MKL and that library is linked
```
$ ldd <armadillo out>/lib/libarmadillo.so
```
**Expected behavior**
The default BLAS/LAPACKimplementation should not hijack the desired libraries (or, in the implementation was selected in an incorrect way, the documentation could be updated)

**Notify maintainers**

@matthewbauer

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.110-1.el7.elrepo.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - channels(afarkas): `"nixpkgs"`
 - nixpkgs: `/home/afarkas/work/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93977
