From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xgboost: 1.7.4 -> 1.7.5
Date: Sat, 01 Apr 2023 00:46:19 +0000
Message-ID: <224150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224150
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

WIP. Updating xgboost to  latest version, including a bump to cudaPackages_11_8. C++ library builds with and without Cuda support, but the R library fails on the error below:
```
➜ nix-build -E "with (import $NIXPKGS{}); let xgb = xgboost.override{rLibrary = true; cudaSupport = true; cudaPackages = cudaPackages_11_8; doCheck = false;}; in rWrapper.override{ packages = [ xgb ]; }"
...
[ 98%] Built target objxgboost
[ 99%] Building CXX object CMakeFiles/runxgboost.dir/src/cli_main.cc.o
[ 99%] Linking CXX executable /build/source/xgboost
/nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: /nix/store/vl893j5kphwcnqyf3qrxcmmjc8zrfa5q-icu4c-72.1/lib/libicuuc.so.72: undefined reference to `std::condition_variable::wait(std::unique_lock<std::mutex>&)@GLIBCXX_3.4.30'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/runxgboost.dir/build.make:325: /build/source/xgboost] Error 1
make[1]: *** [CMakeFiles/Makefile2:224: CMakeFiles/runxgboost.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
@trivialfis - any suggestions on what I can try next?

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224150
base-commit: cae90fefc13696a90e4a2cc1f97601134dbb84b6
