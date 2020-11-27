From: "mradke" <mradke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang_odbc not building correctly on OSX/darwin
Date: Fri, 27 Nov 2020 22:10:47 +0000
Message-ID: <94644.c735000284@nixpkgs.nixlore.dev>
In-Reply-To: <94644@nixpkgs.nixlore.dev>
References: <94644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94644#issuecomment-735000284
X-GitHub-Login: mradke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log for the configure step is this:
```
=== Running configure in /private/tmp/nix-build-erlang-22.3-odbc.drv-0/source/lib/odbc ===
./configure '--prefix=/nix/store/f34wl56wrxxpga6lcm0xwvz1xhjfsks1-erlang-22.3-odbc' '--with-ssl=/nix/store/qd3zw6h4fm0k0nlrya02xi921m4n74fb-openssl-1.1.1g-dev' '--enable-threads' '--enable-smp-support' '-
-enable-kernel-poll' '--enable-hipe' '--with-odbc=/nix/store/2z0cwqcwk21ai7mspflgx0ry4c7jr92k-unixODBC-2.3.7' '--enable-wx' '--enable-darwin-64bit' --disable-option-checking --cache-file=/dev/null --srcdi
r="/private/tmp/nix-build-erlang-22.3-odbc.drv-0/source/lib/odbc"
checking build system type... x86_64-apple-darwin17.7.0
checking host system type... x86_64-apple-darwin17.7.0
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking for mixed cygwin or msys and native VC++ environment... no
checking for mixed cygwin and native MinGW environment... no
checking if we mix cygwin with any native compiler... no
checking if we mix msys with another native compiler... no
checking whether make sets $(MAKE)... yes
checking for ld.sh... ld
checking for rm... /bin/rm
checking for connect... yes
checking for gethostbyname... yes
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /nix/store/9lhg46zfb4i3sl7faaknhfimh3pliwhw-gnugrep-3.4/bin/grep
checking for egrep... /nix/store/9lhg46zfb4i3sl7faaknhfimh3pliwhw-gnugrep-3.4/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking fcntl.h usability... yes
checking fcntl.h presence... yes
checking for fcntl.h... yes
checking netdb.h usability... yes
checking netdb.h presence... yes
checking for netdb.h... yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking sys/socket.h usability... yes
checking sys/socket.h presence... yes
checking for sys/socket.h... yes
checking winsock2.h usability... no
checking winsock2.h presence... no
checking for winsock2.h... no
checking windows.h usability... no
checking windows.h presence... no
checking for windows.h... no
checking for sql.h... yes
checking for sqlext.h... yes
checking for an ANSI C-conforming const... yes
checking for size_t... yes
checking for struct sockaddr_in6.sin6_addr... yes
checking for memset... yes
checking for socket... yes
checking for native win32 threads... no
checking for pthread_create in -lpthread... yes
checking pthread.h usability... yes
checking pthread.h presence... yes
checking for pthread.h... yes
checking pthread/mit/pthread.h usability... no
checking pthread/mit/pthread.h presence... no
checking for pthread/mit/pthread.h... no
checking for SQLAllocHandle in -liodbc... no
checking if we can add -Werror=return-type to CFLAGS (via CFLAGS)... yes
configure: creating ./config.status
config.status: creating c_src/x86_64-apple-darwin17.7.0/Makefile
configure: WARNING: "ODBC library - link check failed"
```

For me this one `checking for SQLAllocHandle in -liodbc... no` stands out: am I wrong, or is the linker trying to link again `iODBC` instead of `unixODBC`, which would need the flag `-lodbc` (if I'm not mistaken)?

Next I'll try to adjust the buildscripts to use `-lodbc` as its flag. Or maybe I'll try to use iODBC instead of unixODBC first in the generic-builder in order to check if my suspicion is correct...

---

Interestingly, in the PostgreSQL odbc driver there is a remark to a CMAKE flag, stating "on darwin this defaults to ON but we want to build against unixODBC": https://github.com/NixOS/nixpkgs/blob/6ab23a0f79895204109b3e97c5f450a5cd0d5b9d/pkgs/development/libraries/unixODBCDrivers/default.nix#L55
