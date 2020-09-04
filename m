From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjack2 doesn't cross-compile
Date: Fri, 04 Sep 2020 17:41:24 +0000
Message-ID: <96548.c687289745@nixpkgs.nixlore.dev>
In-Reply-To: <96548@nixpkgs.nixlore.dev>
References: <96548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96548#issuecomment-687289745
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. With `dontAddWafCrossFlags = true;` that error is gone, but now it fails somewhere during configuration:

```
configuring
configure flags: --prefix=/nix/store/63x9gl37yfbg5n0h8s9cil8ja54gga6y-libjack2-1.9.14-armv6l-unknown-linux-gnueabihf --classic --autostart=dbus --dbus configure
Setting top to                           : /build/source 
Setting out to                           : /build/source/build 
Checking for 'g++' (C++ compiler)        : armv6l-unknown-linux-gnueabihf-g++ 
Checking for 'gcc' (C compiler)          : armv6l-unknown-linux-gnueabihf-gcc 
Checking platform                        : Linux 
Checking for program 'pkg-config'        : not found 
Checking for program 'pkg-config'        : not found 
Checking for program 'pkg-config'        : not found 
Checking for program 'pkg-config'        : not found 
Checking for header windows.h            : not found 
Checking for program 'pkg-config'        : not found 
Checking for header mmsystem.h           : not found 
Checking for program 'pkg-config'        : not found 
Checking for program 'pkg-config'        : not found 
Checking for program 'pkg-config'        : not found 
Checking for program 'pkg-config'        : not found 
Checking for header opus/opus_custom.h   : yes 
Checking for program 'pkg-config'        : not found 
Checking for program 'pkg-config'        : not found 
Checking for program 'pkg-config'        : not found 
Checking for library readline            : yes 
Checking for header readline/readline.h  : yes 
Checking for header systemd/sd-daemon.h  : not found 
Checking for library systemd             : not found 
Checking for header db.h                 : not found 
Checking for library db                  : not found 
Checking for header alloca.h             : yes 
Checking for ppoll                       : yes 
Checking for header execinfo.h           : yes 
Checking for program 'pkg-config'        : not found 
ERROR !! jackdbus will not be built because libdbus-dev is missing
jackdbus was explicitly requested but cannot be built
(complete log in /build/source/build/config.log)
builder for '/nix/store/lyy90vaxxvjfihsky8pwffg394y1nb1l-libjack2-1.9.14-armv6l-unknown-linux-gnueabihf.drv' failed with exit code 1
```
