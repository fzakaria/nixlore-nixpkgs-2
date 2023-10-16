From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: howard-hinnant-date: CMake configuration points to `out` instead of `dev` for includes
Date: Mon, 16 Oct 2023 23:26:02 +0000
Message-ID: <163212.c1765419330@nixpkgs.nixlore.dev>
In-Reply-To: <163212@nixpkgs.nixlore.dev>
References: <163212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163212#issuecomment-1765419330
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was probably fixed by #199323. The example passes on NixOS 23.05, x86_64-linux:

```console
[user@host:~/test/uu]$ nix-shell -p cmake howard-hinnant-date
[nix-shell:~/test/uu]$ mkdir build && cd build
[nix-shell:~/test/build]$ cmake ..
-- The CXX compiler identification is GNU 12.2.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/lcf37pgp3rgww67v9x2990hbfwx96c1w-gcc-wrapper-12.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Configuring done
-- Generating done
-- Build files have been written to: ~/test/build
[nix-shell:~/test/build]$ make
[ 50%] Building CXX object CMakeFiles/yay.dir/yay.cpp.o
[100%] Linking CXX executable yay
[100%] Built target yay
[nix-shell:~/test/build]$ ./yay
[nix-shell:~/test/build]$ echo $?
0
```
