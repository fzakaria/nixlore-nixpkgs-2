From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangStdenv can't produce c++ binaries on x86_64-linux
Date: Sat, 27 Nov 2021 13:51:44 +0000
Message-ID: <147342.c980631853@nixpkgs.nixlore.dev>
In-Reply-To: <147342@nixpkgs.nixlore.dev>
References: <147342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147342#issuecomment-980631853
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce:
c.cpp:
```
#include <vector>
#include <iostream>
#include <algorithm>
#include <random>

int main() {
  std::vector<int> v(12);
  v[0] = 1;
  v[1] = 1;
  for (int i = 2; i<v.size(); i++) {
    v[i] = v[i-1] + v[i-2];
    std::cout << i << " -> " << v[i] << std::endl;
  }
  return 0;
}
```
foo.nix
```
with import ./. {};
clangStdenv.mkDerivation { name = "test"; }
```
`nix-shell foo.nix --run "c++ c.cpp && ./a.out"` works correctly.
tested on 73369f8d0864854d1acfa7f1e6217f7d6b6e3fa1 (nixos-unstable)
