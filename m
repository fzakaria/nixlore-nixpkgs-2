From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 20:58:20 +0000
Message-ID: <172583.c1124288796@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124288796
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For testing the validity of a wordexp-string at build-time, how about simply doing something like this when the C code is being generated:
```c
#include <stdio.h>
#include <wordexp.h>

int main(int argc, char **argv) {
  if (argc != 2) {
    printf("Usage: %s INPUT_STRING\n", argv[0]);
    return -1;
  }
  wordexp_t p;
  return wordexp(argv[1], &p, 0);
}
```
```sh
# This could be packaged in nixpkgs, so that we don't need to compile every time we generate C-code
gcc wordexp-is-valid.c -o wordexp-is-valid

if ./wordexp-is-valid "test-string"; then
  # print out wordexp-code
else
  # print out compiler error macro complaining about bad wordexp
fi
```
