From: "fakedrake" <fakedrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-tools not properly wrapped
Date: Wed, 16 Jun 2021 10:04:38 +0000
Message-ID: <126873.c862227944@nixpkgs.nixlore.dev>
In-Reply-To: <126873@nixpkgs.nixlore.dev>
References: <126873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126873#issuecomment-862227944
X-GitHub-Login: fakedrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the way to run it. It doesn't seem to work:
```
$ git clone --depth 1   https://github.com/NixOS/nixpkgs 
...
$ nix-shell -E 'with import <nixpkgs> {}; callPackage ./nixpkgs/pkgs/development/tools/clang-tools {llvmPackages=llvmPackages_11; stdenv=llvmPackages_11.libcxxStdenv;}' 
$ echo -e "#include <vector>\nint main() {return 0;}" > main.cpp 
$ clang++ main.cpp -o /dev/null 
$ clang-tidy main.cpp -- 
1 error generated. 
Error while processing /tmp/project/main.cpp.
/tmp/project/main.cpp:1:10: error: 'vector' file not found [clang-diagnostic-error]
#include <vector>
         ^
Found compiler error(s).     
```
**Edit:** For some reason nix-shell does not even add clang-tools to my path
```
$ which clang-tidy 
/nix/store/25pygw22zphqwnqfcq2zjx90nzs1p0dm-clang-11.1.0/bin/clang-tidy
$ echo $PATH | grep tools  
```
