From: "neurolabusc" <neurolabusc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Wed, 06 Apr 2022 20:23:35 +0000
Message-ID: <165477.c1090747338@nixpkgs.nixlore.dev>
In-Reply-To: <165477@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#issuecomment-1090747338
X-GitHub-Login: neurolabusc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will let @ningfei comment, his [Cloudflare zlib](https://github.com/ningfei/zlib) fork may not have all of the latest ARM updates as the main branch. However, it does include some ARM SIMD tuning. You can see this when you build the tool as well with his cmake script:

```
git clone --branch development https://github.com/rordenlab/dcm2niix.git
cd dcm2niix
mkdir build && cd build
cmake -DZLIB_IMPLEMENTATION=Cloudflare -DUSE_JPEGLS=ON ..
make

...
-- Performing Test ARM_CRC
-- Performing Test ARM_CRC - Success
-- Found ZLIB: /Users/chrisrorden/neuro/dcm2niix/build/lib/libz.a (found version "1.2.8") 
...

file ./bin/dcm2niix
./bin/dcm2niix: Mach-O 64-bit executable arm64

./bin/dcm2niix 
Chris Rorden's dcm2niiX version v1.0.20220322  (JP-LS:CharLS) Clang12.0.5 ARM (64-bit MacOS)
...
  -z : gz compress images (y/o/i/n/3, default n) [y=pigz, o=optimal pigz, i=internal:zlib, n=no, 3=no,3D]
```

By the way, the proprietary system zlib that comes with the Apple M1 has been specially tuned by Apple, and it clearly uses a lot of the same tricks as CloudFlare. While CloudFlare dramatically outperforms the system zlib on x86-64 MacOS, Windows and Linux distributions, on ARM both the Apple system zlib and CloudFlare are blazing fast.

@ningfei may have a better memory of the OpenJPEG saga, but as I recall if you install the (outstanding) gdcm library from source it will install its own custom OpenJPEG library that is not compatible with the standard library but indistinguishable to compilers of other code. Therefore, I think we have to be very careful about using pre-existing copies of that library.
