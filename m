From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: 0.9.1 -> 0.9.2
Date: Fri, 25 Jun 2021 23:03:19 +0000
Message-ID: <128064.c868874222@nixpkgs.nixlore.dev>
In-Reply-To: <128064@nixpkgs.nixlore.dev>
References: <128064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128064#issuecomment-868874222
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS x86_64:

```
builder for '/nix/store/0w5i4y24x4diqsjymharzxh1npfxdla2-kimageformats-5.81.0.drv' failed with exit code 2; last 10 log lines:
  Scanning dependencies of target kimg_avif
  [ 91%] Building CXX object src/imageformats/CMakeFiles/kimg_avif.dir/kimg_avif_autogen/mocs_compilation.cpp.o
  [ 92%] Building CXX object src/imageformats/CMakeFiles/kimg_avif.dir/avif.cpp.o
  /build/kimageformats-5.81.0/src/imageformats/avif.cpp: In member function 'bool QAVIFHandler::decode_one_frame()':
  /build/kimageformats-5.81.0/src/imageformats/avif.cpp:360:40: error: 'avifImageMirror' {aka 'struct avifImageMirror'} has no member named 'axis'
    360 |         switch (m_decoder->image->imir.axis) {
        |                                        ^~~~
  make[2]: *** [src/imageformats/CMakeFiles/kimg_avif.dir/build.make:95: src/imageformats/CMakeFiles/kimg_avif.dir/avif.cpp.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:309: src/imageformats/CMakeFiles/kimg_avif.dir/all] Error 2
  make: *** [Makefile:149: all] Error 2
```

macos 10.15 produced no new failures.
