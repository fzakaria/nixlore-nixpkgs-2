From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archive on Darwin embed date
Date: Thu, 06 Jul 2023 12:53:51 +0000
Message-ID: <240014.c1623630234@nixpkgs.nixlore.dev>
In-Reply-To: <240014@nixpkgs.nixlore.dev>
References: <240014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240014#issuecomment-1623630234
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin uses `llvm-ar` since #240433 was merged, which supports zeroing out timestamps and should do so by default. When I execute the test on current staging, the result comes back with zeroed out timestamps as expected:
```
$ nix repl -f .
Welcome to Nix 2.11.1. Type :? for help.

Loading installable ''...
Added 19591 variables.
nix-repl> :b runCommandCC "test" {} "echo 'void a(void){}' > a.c; echo 'void b(void){}' > b.c; echo 'void c(void){}' > c.c; echo 'libbug.a(a.o b.o c.o):' > Makefile; make; cp libbug.a $out"


This derivation produced the following outputs:
  out -> /nix/store/hbr16f8clm72fd49bms0knzkpznck59c-test

nix-repl>

$  cat /nix/store/hbr16f8clm72fd49bms0knzkpznck59c-test
!<arch>
#1/12           0           0     0     0       36        `
__.SYMDEh_a#1/4            0           0     0     644     508       `
a.o����
       h �(�(__text__TEXT��__compact_unwind__L ��2
                                                  ��
                                                    P�_�
_altmp1ltmp0
```
