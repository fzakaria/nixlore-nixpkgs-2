From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `mimetic` will fail the build with gcc-11: error: ordered comparison of pointer with integer zero ('char*' and 'int')
Date: Sun, 31 Oct 2021 08:52:32 +0000
Message-ID: <143955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143955
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc-11 now disallows ordered comparison against pointers:
```
$ nix-build -E 'with import <nixpkgs> {}; mimetic.override { stdenv = gcc11Stdenv; }'
...
mmfile.cxx: In member function 'bool mimetic::MMFile::map()':
mmfile.cxx:60:14: error: ordered comparison of pointer with integer zero ('char*' and 'int')
   60 |     if(m_beg > 0)
      |        ~~~~~~^~~
```
### Notify maintainers

@leenaars

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mimetic
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143955
