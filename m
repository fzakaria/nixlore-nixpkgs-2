From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Sun, 05 May 2024 13:11:36 +0000
Message-ID: <252838.c2094805303@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2094805303
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I follow the steps you provided in https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-1815522383, I get the following result:
```
$ cat foo.cc
#include <iostream>

int a_function() {
    return 42;
}

int main() {
  std::cout << "Hello, world!" << std::endl;
  std::cout << a_function() << std::endl;
  return 0;
}
$ clang++ -g ./foo.cc
$ LLDB_DEBUGSERVER_PATH=$(nix build --print-out-paths .#lldb)/bin/lldb-server \
                                                                         lldb \
                                                                             -o 'break set --name a_function' \
                                                                             -o run \
                                                                             -o exit \
                                                                             a.out
(lldb) target create "a.out"
Current executable set to '/Users/reckenrode/Developer/nixpkgs/a.out' (arm64).
(lldb) break set --name a_function
Breakpoint 1: where = a.out`a_function() at foo.cc:4:5, address = 0x00000001000030ac
(lldb) run
error: Connection shut down by remote side while waiting for reply to initial handshake packet
(lldb)
```
It only works if I _don’t_ set `LLDB_DEBUGSERVER_PATH`.
