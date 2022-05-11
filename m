From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 17:53:43 +0000
Message-ID: <172583.c1124087547@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124087547
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if these errors would be possible to detect/rule out at build time already (like the string containing an explicit newline), or if there are some errors that would only be possible to detect at runtime by setting environment variables to something bad.

Another discovery, which seems like it could be very useful when it comes to flags in particular:
```c
// gcc main.c -o main
#include <unistd.h>
#include <stdlib.h>
#include <stdio.h>
#include <wordexp.h>

int main(int argc, char **argv) {
    const char *str = "$0 -before $@ -after";
    wordexp_t p;
    int err = wordexp(str, &p, 0);
    if (err) {
        printf("wordexp failed with error code %i\n", err);
        return err;
    }

    printf("p.offset = %lu\np.we_wordc = %lu\n", p.we_offs, p.we_wordc);
    for (int i = 0; i < p.we_wordc; i++) {
        printf("p.we_wordv[%i] = \"%s\"\n", i, p.we_wordv[i]);
    }
}
```
Running `./main -a -b -c`:
```
p.offset = 0
p.we_wordc = 6
p.we_wordv[0] = "./main"
p.we_wordv[1] = "-before"
p.we_wordv[2] = "-a"
p.we_wordv[3] = "-b"
p.we_wordv[4] = "-c"
p.we_wordv[5] = "-after"
```
