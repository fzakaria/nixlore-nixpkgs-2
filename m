From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `armips` will fail the build with gcc-11: error: 'numeric_limits' is not a member of 'std'
Date: Sun, 31 Oct 2021 08:42:28 +0000
Message-ID: <143953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143953
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due headers changes `gcc-11` fails to build `armips`:
```
$ nix-build -E 'with import <nixpkgs> {}; armips.override { stdenv = gcc11Stdenv; }'
...
/build/source/Core/ExpressionFunctions.cpp: In function 'ExpressionValue expFuncMin(const wstring&, const std::vector<ExpressionValue>&)':
/build/source/Core/ExpressionFunctions.cpp:219:36: error: 'numeric_limits' is not a member of 'std'
  219 |         floatCur = floatMin = std::numeric_limits<double>::max();
      |                                    ^~~~~~~~~~~~~~
```
### Notify maintainers

@marius851000

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: armips
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143953
