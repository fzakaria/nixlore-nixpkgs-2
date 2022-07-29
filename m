From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: 2.22.2 -> 2.23.11
Date: Fri, 29 Jul 2022 17:17:52 +0000
Message-ID: <182614.c1199773773@nixpkgs.nixlore.dev>
In-Reply-To: <182614@nixpkgs.nixlore.dev>
References: <182614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182614#issuecomment-1199773773
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'll want to keep `lilypond` on 1.22, but we can do 1.23 for unstable. Looks like the build is currently failing?

I think `lilypond-unstable` is currently [dropped][1] right now, but I am happy to bring it back!
But regarding the failed packages, I don't think they are depended on lilypond at all? Please correct me if I am wrong about all this though.

spring:
```sh
$ nix why-depends nixpkgs#spring nixpkgs#lilypond
'/nix/store/gkq7vfs0720543qcx1kvh03zpgcm2nbd-spring-105.0.1-1486-g8581792' does not depend on '/nix/store/ikfg4d7q1jqlw290f2pddjfw1pwybz3l-lilypond-2.22.2'
```

springLobby:
```sh
$ nix why-depends nixpkgs#springLobby nixpkgs#lilypond
'/nix/store/5hy48hpvvamw16iivc59cl6aa15v87a8-springlobby-0.270' does not depend on '/nix/store/ikfg4d7q1jqlw290f2pddjfw1pwybz3l-lilypond-2.22.2'
```

and solfege which failed to build because of missing python headers:
```
$ nix why-depends nixpkgs#solfege nixpkgs#lilypond
error: builder for '/nix/store/a5pr2lpcv4mniw1zhd0cx1xvpw8yl8ar-solfege-3.23.4.drv' failed with exit code 1;
       last 10 log lines:
       > checking fcntl.h presence... yes
       > checking for fcntl.h... yes
       > checking sys/ioctl.h usability... yes
       > checking sys/ioctl.h presence... yes
       > checking for sys/ioctl.h... yes
       > checking for unistd.h... (cached) yes
       > configure: error:
       > *** We need the python header files to build the OSS sound module.
       > *** The debian package is called python3-dev, other distributions
       > *** probably have a similar name.
       For full logs, run 'nix log /nix/store/a5pr2lpcv4mniw1zhd0cx1xvpw8yl8ar-solfege-3.23.4.drv'.
```

[1]: https://github.com/NixOS/nixpkgs/commit/389c7cf0a82de3a6de9d1832a4d99fa66d16d91d
