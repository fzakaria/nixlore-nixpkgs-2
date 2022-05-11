From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 18:09:04 +0000
Message-ID: <172583.c1124119883@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124119883
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Single quotes also seem to have a special purpose in the string passed to wordexp:
```c
#include <unistd.h>
#include <stdlib.h>
#include <stdio.h>
#include <wordexp.h>

int main(int argc, char **argv) {
    putenv("expandme=xyz");
    
    const char *str = "$0 '$noexpansion with spaces' $@ -after $expandme";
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
```
./main "-'a" $'-b\nc' "d\ne"

p.offset = 0
p.we_wordc = 8
p.we_wordv[0] = "./main"
p.we_wordv[1] = "$noexpansion with spaces"
p.we_wordv[2] = "-'a"
p.we_wordv[3] = "-b"
p.we_wordv[4] = "c"
p.we_wordv[5] = "d\ne"
p.we_wordv[6] = "-after"
p.we_wordv[7] = "xyz"
```
