From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mympd: init at 6.8.1
Date: Wed, 25 Nov 2020 12:07:46 +0000
Message-ID: <96673.c733667770@nixpkgs.nixlore.dev>
In-Reply-To: <96673@nixpkgs.nixlore.dev>
References: <96673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96673#issuecomment-733667770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on darwin:

```
building
build flags: -j4 -l4 SHELL=/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash
Scanning dependencies of target mympd
Scanning dependencies of target mympd-script
Scanning dependencies of target mympd-config
[  1%] Building C object cli_tools/CMakeFiles/mympd-script.dir/__/dist/src/mongoose/mongoose.c.o
[  2%] Building C object cli_tools/CMakeFiles/mympd-config.dir/mympd-config.c.o
[  3%] Building C object cli_tools/CMakeFiles/mympd-script.dir/mympd-script.c.o
[  3%] Building C object CMakeFiles/mympd.dir/src/main.c.o
clang-7: error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]
clang-7: error: argument unused during compilation: '-s' [-Werror,-Wunused-command-line-argument]
make[2]: *** [cli_tools/CMakeFiles/mympd-script.dir/build.make:95: cli_tools/CMakeFiles/mympd-script.dir/__/dist/src/mongoose/mongoose.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
clang-7: error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]
clang-7: error: argument unused during compilation: '-s' [-Werror,-Wunused-command-line-argument]
clang-7: error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]
clang-7: error: argument unused during compilation: '-s' [-Werror,-Wunused-command-line-argument]
make[2]: *** [cli_tools/CMakeFiles/mympd-config.dir/build.make:82: cli_tools/CMakeFiles/mympd-config.dir/mympd-config.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:171: cli_tools/CMakeFiles/mympd-config.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[2]: *** [cli_tools/CMakeFiles/mympd-script.dir/build.make:82: cli_tools/CMakeFiles/mympd-script.dir/mympd-script.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:144: cli_tools/CMakeFiles/mympd-script.dir/all] Error 2
clang-7: error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]
clang-7: error: argument unused during compilation: '-s' [-Werror,-Wunused-command-line-argument]
make[2]: *** [CMakeFiles/mympd.dir/build.make:82: CMakeFiles/mympd.dir/src/main.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[  4%] Building C object CMakeFiles/mympd.dir/src/api.c.o
[  5%] Building C object CMakeFiles/mympd.dir/src/list.c.o
[  6%] Building C object CMakeFiles/mympd.dir/src/global.c.o
clang-7: error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]
clang-7: error: argument unused during compilation: '-s' [-Werror,-Wunused-command-line-argument]
make[2]: *** [CMakeFiles/mympd.dir/build.make:95: CMakeFiles/mympd.dir/src/api.c.o] Error 1
clang-7: error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]
clang-7: error: argument unused during compilation: '-s' [-Werror,-Wunused-command-line-argument]
clang-7: error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]
clang-7: error: argument unused during compilation: '-s' [-Werror,-Wunused-command-line-argument]
make[2]: *** [CMakeFiles/mympd.dir/build.make:108: CMakeFiles/mympd.dir/src/global.c.o] Error 1
make[2]: *** [CMakeFiles/mympd.dir/build.make:121: CMakeFiles/mympd.dir/src/list.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:117: CMakeFiles/mympd.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
```
