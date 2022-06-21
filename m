From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey_91 can't be built on i686
Date: Tue, 21 Jun 2022 11:16:28 +0000
Message-ID: <177923.c1161606443@nixpkgs.nixlore.dev>
In-Reply-To: <177923@nixpkgs.nixlore.dev>
References: <177923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177923#issuecomment-1161606443
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
/nix/store/anc0xd18885xhyp3hrriqn2hq3v3v3ws-gcc-wrapper-10.3.0/bin/g++ -std=gnu++17 -o e_acos.o -c  -I/build/firefox-91.10.0/obj/dist/sy>
modules/fdlibm/src/e_acosh.o
In file included from /build/firefox-91.10.0/modules/fdlibm/src/e_acos.cpp:44:
/build/firefox-91.10.0/modules/fdlibm/src/math_private.h:34:21: error: conflicting declaration 'typedef __double_t double_t'
   34 | typedef __double_t  double_t;
      |                     ^~~~~~~~
In file included from /nix/store/vwggfsx0bjzzdd6bp2phyl342xf01jij-gcc-10.3.0/include/c++/10.3.0/cmath:45,
                 from /build/firefox-91.10.0/obj/dist/system_wrappers/cmath:3,
                 from /build/firefox-91.10.0/modules/fdlibm/src/e_acos.cpp:41:
/nix/store/1xq789b12h7bvc2h64k7vcd71m9jjc7w-glibc-2.34-210-dev/include/math.h:170:21: note: previous declaration as 'typedef long double>
  170 | typedef long double double_t;
      |                     ^~~~~~~~
make[3]: *** [/build/firefox-91.10.0/config/rules.mk:676: e_acos.o] Error 1
```

Upstream issue: https://bugzilla.mozilla.org/show_bug.cgi?id=1729459
