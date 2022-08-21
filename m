From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: detect libc location at runtime
Date: Sun, 21 Aug 2022 17:33:40 +0000
Message-ID: <181431.c1221589445@nixpkgs.nixlore.dev>
In-Reply-To: <181431@nixpkgs.nixlore.dev>
References: <181431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181431#issuecomment-1221589445
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`orig-libc-dev` is not yet there. My guess is that it's a bootstrap $CC without libc support and it can't yet produce executable binaries:

```
$ ls /nix/store/4hiy0nfv99gsfc1hyss3rcl3sn6panmc-x86_64-unknown-linux-gnu-clang-wrapper-11.1.0/nix-support/
add-flags.sh  add-hardening.sh  add-local-cc-cflags-before.sh  cc-cflags  cc-ldflags  orig-cc  propagated-build-inputs  setup-hook  utils.bash

$ nix develop -i /nix/store/73cdvx5gzdmbgva41b6my2hzzs3cnxvw-compiler-rt-x86_64-unknown-linux-gnu-11.1.0.drv
$$ dev>printf "int main(){}" | $CC -x c - -o a
x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc
x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc_s
x86_64-unknown-linux-gnu-ld: error: unable to find library -lc
x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc
x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc_s
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
