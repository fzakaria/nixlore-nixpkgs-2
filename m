From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: init at 31.0.0p1
Date: Tue, 01 Jun 2021 11:17:46 +0000
Message-ID: <124992.c852043128@nixpkgs.nixlore.dev>
In-Reply-To: <124992@nixpkgs.nixlore.dev>
References: <124992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124992#issuecomment-852043128
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it looks like the Nix build sandboxing on my non-NixOS build host isn't properly working (anymore?).
I've built it on a NixOS host now.

Edit: Force pushed again to fix the AArch64 build:
```
[ 50%] Building C object vendor/CMakeFiles/libext2fs.dir/e2fsprogs/misc/create_inode.c.o
In file included from /build/android-tools-31.0.0p1/vendor/adb/client/file_sync_client.cpp:46:
/build/android-tools-31.0.0p1/vendor/adb/compression_utils.h:21:10: fatal error: span: No such file or directory
   21 | #include <span>
      |          ^~~~~~
compilation terminated.
make[2]: *** [vendor/CMakeFiles/libadb.dir/build.make:205: vendor/CMakeFiles/libadb.dir/adb/client/file_sync_client.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```
