From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.5.4 -> 2.6.1
Date: Fri, 18 Mar 2022 23:23:56 +0000
Message-ID: <149876.c1072884369@nixpkgs.nixlore.dev>
In-Reply-To: <149876@nixpkgs.nixlore.dev>
References: <149876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149876#issuecomment-1072884369
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same failures happen on master. But it seems like this library is only used by the packages that fail, so not sure it makes sense to merge this.

```
-- Adding OpenMP CXX_FLAGS: -fopenmp
-- Will link against OpenMP libraries: /nix/store/fqwmzhg4q9nwrcc8s63h9xh6wnj5y24a-gcc-7.5.0-lib/lib/libgomp.so;/nix/store/q29bwjibv9gi9n86203s38n0577w09sx-glibc-2.33-117/lib/libpthread.so
-- Found CUDA: /nix/store/rclmj9izhxwhgwrgjk97mka3ndm4bzyn-cudatoolkit-10.1.243 (found version "10.1")
-- Caffe2: CUDA detected: 10.1
-- Caffe2: CUDA nvcc is: /nix/store/rclmj9izhxwhgwrgjk97mka3ndm4bzyn-cudatoolkit-10.1.243/bin/nvcc
-- Caffe2: CUDA toolkit directory: /nix/store/rclmj9izhxwhgwrgjk97mka3ndm4bzyn-cudatoolkit-10.1.243
CMake Error at cmake/public/cuda.cmake:42 (message):
  PyTorch requires CUDA 10.2 or above.
Call Stack (most recent call first):
  cmake/Dependencies.cmake:1191 (include)
  CMakeLists.txt:653 (include)
```

@rehno-lindeque I see you're updating pytorch in https://github.com/NixOS/nixpkgs/pull/164712, would it be worth bringing this into your PR?
