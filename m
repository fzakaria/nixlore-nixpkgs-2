From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `hashdeep`: will fail the build with gcc-11: error: ordered comparison of pointer with integer zero
Date: Sun, 31 Oct 2021 10:19:34 +0000
Message-ID: <143968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143968
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc-11 now disallows ordered comparison against pointers:
```
$ nix-build -E 'with import <nixpkgs> {}; hashdeep.override { stdenv = gcc11Stdenv; }'
...
hash.cpp: In member function 'void file_data_hasher_t::hash()':
hash.cpp:282:26: error: ordered comparison of pointer with integer zero ('const unsigned char*' and 'int')
  282 |             if(fdht->base>0){
      |                ~~~~~~~~~~^~
```
### Notify maintainers

@karantan

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: hashdeep
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143968
