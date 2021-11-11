From: "shaunsingh" <shaunsingh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovide fails to build on `aarch64-darwin`
Date: Thu, 11 Nov 2021 23:45:43 +0000
Message-ID: <145523.c966704653@nixpkgs.nixlore.dev>
In-Reply-To: <145523@nixpkgs.nixlore.dev>
References: <145523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145523#issuecomment-966704653
X-GitHub-Login: shaunsingh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that error is fixed but there is another one:
(full output: https://pastebin.com/Gi3PY9KM)
```bash
  Python 2 found: "python"
  Skia args: is_official_build=true is_debug=false skia_enable_gpu=true skia_use_gl=true skia_use_egl=false skia_use_x11=false skia_use_system_libpng=false skia_use_libwebp_encode=false skia_use_libwebp_decode=false skia_use_system_zlib=false skia_use_xps=false skia_use_dng_sdk=false cc="clang" cxx="clang++" skia_use_icu=false skia_use_system_libjpeg_turbo=false target_os="mac" target_cpu="arm64" skia_use_expat=true skia_use_system_expat=false extra_cflags=["-O3"]
  ERROR at //gn/skia/BUILD.gn:44:7: Script returned non-zero exit code.
        exec_script("../find_xcode_sysroot.py", [ "macosx" ], "trim string")
        ^----------
  Current dir: /private/tmp/nix-build-neovide-unstable-2021-10-09.drv-0/source/target/aarch64-apple-darwin/release/build/skia-bindings-9a9b21bf4df377c3/out/skia/
  Command: python /nix/store/kw1vcfbfz37w2sgk6scigkvmc10hadxl-source/gn/find_xcode_sysroot.py macosx
  Returned 1.
  stderr:

  Traceback (most recent call last):
    File "/nix/store/kw1vcfbfz37w2sgk6scigkvmc10hadxl-source/gn/find_xcode_sysroot.py", line 15, in <module>
      print(subprocess.check_output(['xcrun', '--sdk', sdk, '--show-sdk-path']))
    File "/nix/store/97d463pna02mfv6zbaskm5xsivkhc58c-python-2.7.18/lib/python2.7/subprocess.py", line 216, in check_output
      process = Popen(stdout=PIPE, *popenargs, **kwargs)
    File "/nix/store/97d463pna02mfv6zbaskm5xsivkhc58c-python-2.7.18/lib/python2.7/subprocess.py", line 394, in __init__
      errread, errwrite)
    File "/nix/store/97d463pna02mfv6zbaskm5xsivkhc58c-python-2.7.18/lib/python2.7/subprocess.py", line 1047, in _execute_child
      raise child_exception
  OSError: [Errno 2] No such file or directory

  See //gn/BUILDCONFIG.gn:175:3: which caused the file to be included.
    "//gn/skia:default",
    ^------------------

  --- stderr
  thread 'main' panicked at '""', /private/tmp/nix-build-neovide-unstable-2021-10-09.drv-0/neovide-unstable-2021-10-09-vendor.tar.gz/skia-bindings/build_support/skia/config.rs:369:9
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: build failed
error: builder for '/nix/store/6lfz6b7v88s2i1l8ni5nqyr2s7xv85r8-neovide-unstable-2021-10-09.drv' failed with exit code 101;
       last 10 log lines:
       >
       >   See //gn/BUILDCONFIG.gn:175:3: which caused the file to be included.
       >     "//gn/skia:default",
       >     ^------------------
       >
       >   --- stderr
       >   thread 'main' panicked at '""', /private/tmp/nix-build-neovide-unstable-2021-10-09.drv-0/neovide-unstable-2021-10-09-vendor.tar.gz/skia-bindings/build_support/skia/config.rs:369:9
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
       For full logs, run 'nix log /nix/store/6lfz6b7v88s2i1l8ni5nqyr2s7xv85r8-neovide-unstable-2021-10-09.drv'.

```
