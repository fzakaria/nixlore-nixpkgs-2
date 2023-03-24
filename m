From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jdk11_webkit: init
Date: Fri, 24 Mar 2023 22:10:39 +0000
Message-ID: <216611.c1483489545@nixpkgs.nixlore.dev>
In-Reply-To: <216611@nixpkgs.nixlore.dev>
References: <216611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216611#issuecomment-1483489545
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to build successfully.

1. Local file dependency ([Grade - File dependencies](https://docs.gradle.org/current/userguide/declaring_dependencies.html#sub:file_dependencies))
```
--replace 'icu name: "icu4c-''${icuFileVersion}-data-bin-l", ext: "zip"' 'icu files("${icuBinLZip}")'
```
2. But it is not enough, we also need to preserve the original file name (well, at least part of it ), because of [a glob in a make file](https://github.com/openjdk/jfx11u/blob/11.0.19%2B0/modules/javafx.web/src/main/native/Source/ThirdParty/icu/CMakeLists.txt#L584): `icu4c-*.zip`.
```
<=====--------> 41% EXECUTING [5m 58s]> :web:compileNativeLinux[ 29%] Built target data_as_asm
[ 29%] Generating ../../../icu/data/icudt71l.dat
java.io.FileNotFoundException:  (No such file or directory)
        at java.base/java.io.FileInputStream.open0(Native Method)
        at java.base/java.io.FileInputStream.open(FileInputStream.java:216)
        at java.base/java.io.FileInputStream.<init>(FileInputStream.java:157)
        at java.base/java.io.FileInputStream.<init>(FileInputStream.java:111)
        at jdk.jartool/sun.tools.jar.Main.run(Main.java:388)
        at jdk.jartool/sun.tools.jar.Main.main(Main.java:1683)
make[2]: *** [Source/ThirdParty/icu/CMakeFiles/icudata.dir/build.make:78: icu/data/icudt71l.dat] Error 1
make[1]: *** [CMakeFiles/Makefile2:1227: Source/ThirdParty/icu/CMakeFiles/icudata.dir/all] Error 2
make: *** [Makefile:111: all] Error 2
```
Success (WebKit build took ~50 minutes):
```sh
$ ls -lh /nix/store/bxj2zrgjp4jzglxz2yxclklc0sd99lvf-openjfx-modular-sdk-17.0.6+3/modules_libs/javafx.web/
total 94M
-r-xr-xr-x 1 root root 94M Jan  1  1970 libjfxwebkit.so
```
