From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: archive on Darwin embed date
Date: Mon, 26 Jun 2023 22:35:49 +0000
Message-ID: <240014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240014
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
% nix repl --file nixpkgs
Welcome to Nix 2.15.1. Type :? for help.

Loading installable ''...
Added 18853 variables.
nix-repl> :b runCommandCC "test" {} "echo 'void a(void){}' > a.c; echo 'void b(void){}' > b.c; echo 'void c(void){}' > c.c; echo 'libbug.a(a.o b.o c.o):' > Makefile; make; cp libbug.a $out"

This derivation produced the following outputs:
  out -> /nix/store/yg3d29db02r1klr3cscw8qadrzkxj4hw-test

nix-repl>
% cat /nix/store/yg3d29db02r1klr3cscw8qadrzkxj4hw-test
!<arch>
#1/20           1687814346  301   30000 100644  44        `
__.SYMDEF SORTE_a#1/12           1687814341  301   30000 100644  612       `
a.o����� 8h�h__text__TEXT��__compact_unwind__L �8__eh_frame__TEXT(@�
                                                                    h$

@P
  PUH��]�zRx
_a         �$��������A�C



%
```
You can see 1687814346 (date of when I run the command) appear in the resulting object. IIRC I have tried a similar example on x86_64-linux and it produced identical archive. So the Darwin ar tool should also be patched to not save the timestamp or respect DATE_SOURCE_EPOCH

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240014
