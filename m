From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flawfinder
Date: Wed, 24 Mar 2021 00:14:30 +0000
Message-ID: <117382.c805366287@nixpkgs.nixlore.dev>
In-Reply-To: <117382@nixpkgs.nixlore.dev>
References: <117382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117382#issuecomment-805366287
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me on NixOS. I wrote a simple c program that it found the vuln in:
```c
#include <stdio.h>

int main() {
  char *buffer;

  gets("%s", &buffer);
  printf("%s", buffer);

  return 0;
}
```
where it gave:
```text
main.c:6:  [5] (buffer) gets:
  Does not check for buffer overflows (CWE-120, CWE-20). Use fgets() instead.
```
