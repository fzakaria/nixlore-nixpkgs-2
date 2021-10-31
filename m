From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `intel-graphics-compiler` will fail the build with gcc-11: error: 'numeric_limits' is not a member of 'std'
Date: Sun, 31 Oct 2021 09:15:49 +0000
Message-ID: <143959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143959
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc-11` slightly change headers layout and exposed missing includes:
```
$ nix-build -E 'with import <nixpkgs> {}; intel-graphics-compiler.override { stdenv = gcc11Stdenv; }'
...
/build/source/visa/iga/IGALibrary/IR/SWSBSetter.cpp: In member function 'void iga::SWSBAnalyzer::run()':
/build/source/visa/iga/IGALibrary/IR/SWSBSetter.cpp:822:39: error: 'numeric_limits' is not a member of 'std'
  822 |         const InstIDs math_id = {std::numeric_limits<uint32_t>::max(), 0};
      |                                       ^~~~~~~~~~~~~~
```
### Notify maintainers

@gloaming

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: intel-graphics-compiler
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143959
