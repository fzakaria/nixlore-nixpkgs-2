From: "jpverde" <jpverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doas does not cross-compile
Date: Tue, 04 Apr 2023 20:02:34 +0000
Message-ID: <224490.c1496523602@nixpkgs.nixlore.dev>
In-Reply-To: <224490@nixpkgs.nixlore.dev>
References: <224490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224490#issuecomment-1496523602
X-GitHub-Login: jpverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Executing `nix-shell -p doas` on a Macbook Pro M1 i get the same error
```
clang -I. -Ilibopenbsd -O2 -Wall -Wextra -D__darwin__    -c -o pam.o pam.c
clang -I. -Ilibopenbsd -O2 -Wall -Wextra -D__darwin__    -c -o timestamp.o timestamp.c
timestamp.c:65:10: fatal error: 'sys/vfs.h' file not found
#include <sys/vfs.h>
         ^~~~~~~~~~~
1 error generated.
make: *** [<builtin>: timestamp.o] Error 1
rm parse.c
error: builder for '/nix/store/66fvlrxqaazlazxybp2cp4g1v336gac5-doas-6.8.2.drv' failed with exit code 2;
       last 10 log lines:
       > clang -I. -Ilibopenbsd -O2 -Wall -Wextra -D__darwin__    -c -o libopenbsd/bsd-setres_id.o libopenbsd/bsd-setres_id.c
       > clang -I. -Ilibopenbsd -O2 -Wall -Wextra -D__darwin__    -c -o libopenbsd/closefrom.o libopenbsd/closefrom.c
       > clang -I. -Ilibopenbsd -O2 -Wall -Wextra -D__darwin__    -c -o pam.o pam.c
       > clang -I. -Ilibopenbsd -O2 -Wall -Wextra -D__darwin__    -c -o timestamp.o timestamp.c
       > timestamp.c:65:10: fatal error: 'sys/vfs.h' file not found
       > #include <sys/vfs.h>
       >          ^~~~~~~~~~~
       > 1 error generated.
       > make: *** [<builtin>: timestamp.o] Error 1
       > rm parse.c
       For full logs, run 'nix log /nix/store/66fvlrxqaazlazxybp2cp4g1v336gac5-doas-6.8.2.drv'.
       ```
