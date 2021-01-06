From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soundmodem
Date: Wed, 06 Jan 2021 08:48:52 +0000
Message-ID: <108545.c755168766@nixpkgs.nixlore.dev>
In-Reply-To: <108545@nixpkgs.nixlore.dev>
References: <108545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108545#issuecomment-755168766
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build it right now (on x86_64-linux), but the builder throws following error:
```
In file included from gendf9icfilt.cc:39:
../matlib/mat.hh: In function 'void mdet(const T*, unsigned int)':
../matlib/mat.hh:101:24: error: return-statement with a value, in function returning 'void' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  101 |                 return 0;
      |                        ^
make[2]: *** [Makefile:349: gendf9icfilt.o] Error 1
make[2]: Leaving directory '/build/soundmodem-0.18/fsk'
make[1]: *** [Makefile:348: all-recursive] Error 1
make[1]: Leaving directory '/build/soundmodem-0.18'
make: *** [Makefile:288: all] Error 2
builder for '/nix/store/pjmpzcm01191h6ic75afa6lrd28wb2n3-soundmodem.drv' failed with exit code 2
```
As I haven't worked with C++, I don't know if this is a gcc issue or an error in the source code, could you please check? 
I guess changing the return value might fix it.
