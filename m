From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: memorymapping fails to build: src/fmemopen.c:62:18: error: invalid operands to binary >= (have 'fpos_t' and 'int')
Date: Sat, 18 Sep 2021 08:31:42 +0000
Message-ID: <138378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138378
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`memorymapping` fails to build as: https://hydra.nixos.org/build/153173858
```
src/fmemopen.c: In function 'seekfn':
src/fmemopen.c:62:18: error: invalid operands to binary >= (have 'fpos_t' and 'int')
   62 |       if (offset >= 0) {
      |                  ^~
src/fmemopen.c:63:9: error: aggregate value used where an integer was expected
   63 |         pos = (size_t)offset;
      |         ^~~
src/fmemopen.c:70:18: error: invalid operands to binary >= (have 'fpos_t' and 'int')
   70 |       if (offset >= 0 || (size_t)(-offset) <= mem->pos) {
      |                  ^~
```
### Notify maintainers

@veprbl

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: memorymapping
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138378
