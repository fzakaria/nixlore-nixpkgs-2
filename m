From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: add system-wide configuration file
Date: Sun, 30 Jun 2024 19:08:25 +0000
Message-ID: <213244.c2198653627@nixpkgs.nixlore.dev>
In-Reply-To: <213244@nixpkgs.nixlore.dev>
References: <213244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213244#issuecomment-2198653627
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my knowledge, pretty printers have nothing to do with the central config file. On NixOS there can be several versions of the same standard library, so several versions of the same pretty printer python script. Therefore no central config file can point to the correct one, only the standard library that is used in the debuggee can. This currently works, provided that for a library /nix/store/$path/libfoo.so.py you have the pretty printer besides it as /nix/store/$path/libfoo.so-gdb.py. For example besides
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libstdc++.so.6.0.32 there is /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libstdc++.so.6.0.32-gdb.py
Of course you also need debug infos for it to work. I obtain them by settting up nixseparatedebuginfod https://search.nixos.org/options?channel=24.05&show=services.nixseparatedebuginfod.enable&from=0&size=50&sort=relevance&type=packages&query=nixseparate

To test this I wrote a small cpp file
```cpp
#include <iostream>
#include <ostream>
#include <string>
#include <vector>

[[gnu::noinline]]
void f(std::vector<std::string> &v) {
  for (const auto& e: v) {
    std::cout << e << std::endl;
  }
}
int main(int argc, char** argv) {
  std::vector<std::string> v;
  for (int i=0; i<argc; i++) {
    v.push_back(argv[i]);
  }
  f(v);
  return 0;
}
```
compiled it with -g and opened with gdb
```
start
Downloading separate debug info for /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/ld-linux-x86-64.so.2
Downloading separate debug info for system-supplied DSO at 0x7ffff7fc6000                                                                                                                    
Downloading separate debug info for /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libm.so.6                                                                                  
Downloading separate debug info for /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6 
b f
c
p v
$1 = std::vector of length 1, capacity 1 = {"/tmp/a.out"}
info pretty-printer
global pretty-printers:
  builtin
    mpx_bound128
objfile /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libstdc++.so.6 pretty-printers:
  libstdc++-v6
    __gnu_cxx::_Slist_iterator
    __gnu_cxx::__8::_Slist_iterator
    __gnu_cxx::__8::__normal_iterator
    __gnu_cxx::__8::slist
    __gnu_cxx::__normal_iterator
    __gnu_cxx::slist
    __gnu_debug::_Safe_iterator
    std::_Bit_const_iterator
    std::_Bit_iterator
    std::_Bit_reference
[...]
```
as you can see the pretty printer works fine.
