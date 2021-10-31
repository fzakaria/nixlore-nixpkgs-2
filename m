From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `stuntrally` will fail the build with gcc-11: error: reference to 'optional' is ambiguous
Date: Sun, 31 Oct 2021 10:27:54 +0000
Message-ID: <143970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143970
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc-11` rearranged something in it's headers to expose `std::optional` to clash with local definition:
```
nix-build -E 'with import <nixpkgs> {}; stuntrally.override { stdenv = gcc11Stdenv; }'
....
/build/source/source/vdrift/track.cpp:186:1: error: reference to 'optional' is ambiguous
  186 | optional <const BEZIER *> ROADSTRIP::FindBezierAtOffset(const BEZIER * bezier, int offset) const
      | ^~~~~~~~
```
### Notify maintainers

@pSub

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: stuntrally
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143970
