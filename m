From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PoC: darwin.apple_sdk_11_0.gcc12Stdenv: init
Date: Sat, 11 Feb 2023 13:39:32 +0000
Message-ID: <215059.c1426772019@nixpkgs.nixlore.dev>
In-Reply-To: <215059@nixpkgs.nixlore.dev>
References: <215059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215059#issuecomment-1426772019
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And `darwin.apple_sdk_11_0.gcc12Stdenv` works, ironically...

Also for the error under `clang15Stdenv`:
```bash
...
clang++ -c -Wall -Wextra -Wshadow -Wold-style-cast -Woverloaded-virtual -pedantic -O3  -march=native -std=c++2a signalbackup/setcolumnnames.cc -o signalbackup/o/setcolumnnames.o
In file included from signalbackup/htmlprepbody.cc:20:
In file included from signalbackup/signalbackup.ih:20:
In file included from signalbackup/signalbackup.h:23:
In file included from signalbackup/../sqlitedb/sqlitedb.h:25:
In file included from /nix/store/54g2wsly5nqn640f7yyjab81fc4vn61s-libcxx-15.0.7-dev/include/c++/v1/vector:275:
In file included from /nix/store/54g2wsly5nqn640f7yyjab81fc4vn61s-libcxx-15.0.7-dev/include/c++/v1/__algorithm/equal.h:13:
/nix/store/54g2wsly5nqn640f7yyjab81fc4vn61s-libcxx-15.0.7-dev/include/c++/v1/__algorithm/comp.h:73:71: error: invalid operands to binary expression ('const SignalBackup::Range' and 'const SignalBackup::Range')
    bool operator()(const _T1& __x, const _T1& __y) const {return __x < __y;}
...
```
