From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to Build Qt5 Project
Date: Wed, 12 May 2021 19:38:17 +0000
Message-ID: <122444.c840046248@nixpkgs.nixlore.dev>
In-Reply-To: <122444@nixpkgs.nixlore.dev>
References: <122444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122444#issuecomment-840046248
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce on 20.09 but not unstable, it looks like it has already been fixed. Can you confirm this ? You can test with `nix-shell .... -I nixpkgs=channel:nixos-unstable`.

On 20.09, adding libglvnd to the shell works and looks like the correct solution. mesa is only correct with some graphic cargs, whereas libglvnd will automatically dispatch to the correct vendor-dependent implementation.

Finally, something must be missing from your CMakeLists.txt because it does not compile:
```
[1] /tmp/repro 
$  mkdir build; cd build
                                                                                                                                                                                              
[1] /tmp/repro/build 
$  cmake ..
-- The CXX compiler identification is GNU 10.2.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/zzvq5qwlm2xikawfqxb0q8gl2bw391a9-gcc-wrapper-10.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring done
-- Generating done
-- Build files have been written to: /tmp/repro/build
                                                                                                                                                                                              
[1] /tmp/repro/build 
$  make
Scanning dependencies of target QTest_autogen
[ 25%] Automatic MOC and UIC for target QTest
[ 25%] Built target QTest_autogen
Scanning dependencies of target QTest
[ 50%] Building CXX object CMakeFiles/QTest.dir/QTest_autogen/mocs_compilation.cpp.o
[ 75%] Building CXX object CMakeFiles/QTest.dir/main.cpp.o
/tmp/repro/main.cpp:1:10: erreur fatale: QApplication : No such file or directory
    1 | #include <QApplication>
      |          ^~~~~~~~~~~~~~
compilation terminée.
make[2]: *** [CMakeFiles/QTest.dir/build.make:95 : CMakeFiles/QTest.dir/main.cpp.o] Erreur 1
make[1]: *** [CMakeFiles/Makefile2:96 : CMakeFiles/QTest.dir/all] Erreur 2
make: *** [Makefile:103 : all] Erreur 2

```
