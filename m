From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnijfilter2: 6.10 -> 6.40
Date: Fri, 22 Jul 2022 08:11:09 +0000
Message-ID: <180681.c1192304711@nixpkgs.nixlore.dev>
In-Reply-To: <180681@nixpkgs.nixlore.dev>
References: <180681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180681#issuecomment-1192304711
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cnijfilter2 no longer builds on top of master. The same is true for the version that's already there.

```
/nix/store/0gzd0049bywqhzi5anbydsxil7r1lfrj-binutils-2.38/bin/ld: cnijifnet2.o:(.bss+0x0): multiple definition of `GET_PROTOCOL'; cnijlgmon3.o:(.bss+0x0): first defined here
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:404: cnijlgmon3] Error 1
make[2]: Leaving directory '/build/source/lgmon3/src'
make[1]: *** [Makefile:416: all-recursive] Error 1
make[1]: Leaving directory '/build/source/lgmon3'
make: *** [Makefile:348: all] Error 2
error: build of '/nix/store/y3zx9v50p08hpkfrr5x59rck6hnaaamh-cnijfilter2-6.40.drv' on 'ssh://remote-build-user@sintra.home.arpa' failed: builder for '/nix/store/y3zx9v50p08hpkfrr5x59rck6hnaaamh-cnijfilter2-6.40.drv' failed with exit code 2;
       last 10 log lines:
       > mv -f .deps/cnijutil.Tpo .deps/cnijutil.Po
       > /nix/store/qm2lv1gpbyn0rsfai40cbvj3h4gz69yc-bash-5.1-p16/bin/bash ../libtool  --tag=CC   --mode=link gcc  -O2 -Wall -I/nix/store/ngz3ki94j4rkgldqnwpsascm3hfmd9xn-libusb-1.0.26-dev/include/libusb-1.0 -I./common -I/nix/store/blmrii1hvd4cc3lralj91ll7a079pxd7-libxml2-2.9.14-dev/include/libxml2   -o cnijlgmon3 cnijcomif.o cnijifusb.o cnijlgmon3.o cnijifnet.o keytext.o cnijifnet2.o cnijutil.o -ldl -lusb-1.0 -lcnnet2 -lxml2 -lcnbpcnclapicom2 -lcnbpnet30 -lcups
       > libtool: link: gcc -O2 -Wall -I/nix/store/ngz3ki94j4rkgldqnwpsascm3hfmd9xn-libusb-1.0.26-dev/include/libusb-1.0 -I./common -I/nix/store/blmrii1hvd4cc3lralj91ll7a079pxd7-libxml2-2.9.14-dev/include/libxml2 -o cnijlgmon3 cnijcomif.o cnijifusb.o cnijlgmon3.o cnijifnet.o keytext.o cnijifnet2.o cnijutil.o  -ldl -lusb-1.0 -lcnnet2 -lxml2 -lcnbpcnclapicom2 -lcnbpnet30 -lcups
       > /nix/store/0gzd0049bywqhzi5anbydsxil7r1lfrj-binutils-2.38/bin/ld: cnijifnet2.o:(.bss+0x0): multiple definition of `GET_PROTOCOL'; cnijlgmon3.o:(.bss+0x0): first defined here
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [Makefile:404: cnijlgmon3] Error 1
       > make[2]: Leaving directory '/build/source/lgmon3/src'
       > make[1]: *** [Makefile:416: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source/lgmon3'
       > make: *** [Makefile:348: all] Error 2
       For full logs, run 'nix log /nix/store/y3zx9v50p08hpkfrr5x59rck6hnaaamh-cnijfilter2-6.40.drv'.
error: builder for '/nix/store/y3zx9v50p08hpkfrr5x59rck6hnaaamh-cnijfilter2-6.40.drv' failed with exit code 1;
       last 10 log lines:
       > mv -f .deps/cnijutil.Tpo .deps/cnijutil.Po
       > /nix/store/qm2lv1gpbyn0rsfai40cbvj3h4gz69yc-bash-5.1-p16/bin/bash ../libtool  --tag=CC   --mode=link gcc  -O2 -Wall -I/nix/store/ngz3ki94j4rkgldqnwpsascm3hfmd9xn-libusb-1.0.26-dev/include/libusb-1.0 -I./common -I/nix/store/blmrii1hvd4cc3lralj91ll7a079pxd7-libxml2-2.9.14-dev/include/libxml2   -o cnijlgmon3 cnijcomif.o cnijifusb.o cnijlgmon3.o cnijifnet.o keytext.o cnijifnet2.o cnijutil.o -ldl -lusb-1.0 -lcnnet2 -lxml2 -lcnbpcnclapicom2 -lcnbpnet30 -lcups
       > libtool: link: gcc -O2 -Wall -I/nix/store/ngz3ki94j4rkgldqnwpsascm3hfmd9xn-libusb-1.0.26-dev/include/libusb-1.0 -I./common -I/nix/store/blmrii1hvd4cc3lralj91ll7a079pxd7-libxml2-2.9.14-dev/include/libxml2 -o cnijlgmon3 cnijcomif.o cnijifusb.o cnijlgmon3.o cnijifnet.o keytext.o cnijifnet2.o cnijutil.o  -ldl -lusb-1.0 -lcnnet2 -lxml2 -lcnbpcnclapicom2 -lcnbpnet30 -lcups
       > /nix/store/0gzd0049bywqhzi5anbydsxil7r1lfrj-binutils-2.38/bin/ld: cnijifnet2.o:(.bss+0x0): multiple definition of `GET_PROTOCOL'; cnijlgmon3.o:(.bss+0x0): first defined here
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [Makefile:404: cnijlgmon3] Error 1
       > make[2]: Leaving directory '/build/source/lgmon3/src'
       > make[1]: *** [Makefile:416: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source/lgmon3'
       > make: *** [Makefile:348: all] Error 2
       For full logs, run 'nix log /nix/store/y3zx9v50p08hpkfrr5x59rck6hnaaamh-cnijfilter2-6.40.drv'.
```
