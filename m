From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules: add auth-a2aclr
Date: Wed, 26 Jan 2022 10:24:39 +0000
Message-ID: <134332.c1022063409@nixpkgs.nixlore.dev>
In-Reply-To: <134332@nixpkgs.nixlore.dev>
References: <134332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134332#issuecomment-1022063409
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected, the header file was (re)moved:
```sh
error: builder for '/nix/store/i4wb519qc5w0g9p0rvi1xp4gq7lfri7h-nginx-1.20.2.drv' failed with exit code 2;
       last 10 log lines:
       > gcc -c -pipe  -O -W -Wall -Wpointer-arith -Wno-unused-parameter -Werror -g   -I src/core -I src/event -I src/event/modules -I src/os/unix -I /nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp -I /usr/include/libxml2 -I objs -I src/http -I src/http/modules -I src/http/v2 -I src/stream \
       >     -o objs/addon/y5a68vw53lbwkqyfqwq9j8af8hjg0z6b-auth-a2aclr/ngx_http_auth_a2aclr_module.o \
       >     /nix/store/y5a68vw53lbwkqyfqwq9j8af8hjg0z6b-auth-a2aclr/ngx_http_auth_a2aclr_module.c
       > /nix/store/y5a68vw53lbwkqyfqwq9j8af8hjg0z6b-auth-a2aclr/ngx_http_auth_a2aclr_module.c:24:10: fatal error: arpa2/a2aclr.h: No such file or directory
       >    24 | #include <arpa2/a2aclr.h>
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[1]: *** [objs/Makefile:2090: objs/addon/y5a68vw53lbwkqyfqwq9j8af8hjg0z6b-auth-a2aclr/ngx_http_auth_a2aclr_module.o] Error 1
       > make[1]: Leaving directory '/build/nginx-1.20.2'
       > make: *** [Makefile:10: build] Error 2
```
It seems to have been removed in [v2.0.0](https://gitlab.com/arpa2/arpa2common/-/tree/v2.0.0). An update to the nginx module itself is required to keep it working with the latest version.
