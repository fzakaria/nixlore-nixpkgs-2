From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: 5.2.1 -> 5.3.0
Date: Sat, 07 May 2022 16:31:16 +0000
Message-ID: <171859.c1120237262@nixpkgs.nixlore.dev>
In-Reply-To: <171859@nixpkgs.nixlore.dev>
References: <171859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171859#issuecomment-1120237262
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jemalloc actually built fine for me on x86_64-darwin. I noticed an error when building arrow-cpp:

```
FAILED: jemalloc_ep-prefix/src/jemalloc_ep-stamp/jemalloc_ep-download /tmp/nix-build-arrow-cpp-7.0.0.drv-0/apache-arrow-7.0.0/cpp/build/jemalloc_ep-prefix/src/jemalloc_ep-stamp/jemalloc_ep-download 
cd /tmp/nix-build-arrow-cpp-7.0.0.drv-0/apache-arrow-7.0.0/cpp/build/jemalloc_ep-prefix/src && /nix/store/adz1y9msj0fiiqbm5hhgv2w0fghy1r79-cmake-3.22.3/bin/cmake -P /tmp/nix-build-arrow-cpp-7.0.0.drv-0/apache-arrow-7.0.0/cpp/build/jemalloc_ep-prefix/src/jemalloc_ep-stamp/verify-jemalloc_ep.cmake && /nix/store/adz1y9msj0fiiqbm5hhgv2w0fghy1r79-cmake-3.22.3/bin/cmake -P /tmp/nix-build-arrow-cpp-7.0.0.drv-0/apache-arrow-7.0.0/cpp/build/jemalloc_ep-prefix/src/jemalloc_ep-stamp/extract-jemalloc_ep.cmake && /nix/store/adz1y9msj0fiiqbm5hhgv2w0fghy1r79-cmake-3.22.3/bin/cmake -E touch /tmp/nix-build-arrow-cpp-7.0.0.drv-0/apache-arrow-7.0.0/cpp/build/jemalloc_ep-prefix/src/jemalloc_ep-stamp/jemalloc_ep-download
-- verifying file...
     file='/nix/store/8mgf4w29ph7vnfd2cvvq8ihfl3kpw09i-jemalloc-5.3.0.tar.bz2'
CMake Error at jemalloc_ep-stamp/verify-jemalloc_ep.cmake:29 (message):
  error: SHA256 hash of

    /nix/store/8mgf4w29ph7vnfd2cvvq8ihfl3kpw09i-jemalloc-5.3.0.tar.bz2

  does not match expected value

    expected: '34330e5ce276099e2e8950d9335db5a875689a4c6a56751ef3b1d8c537f887f6'
      actual: '2db82d1e7119df3e71b7640219b6dfe84789bc0537983c3b7ac4f7189aecfeaa'
```
