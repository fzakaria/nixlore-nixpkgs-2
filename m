From: "rndmono" <rndmono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.16.1
Date: Sun, 08 Oct 2023 07:49:49 +0000
Message-ID: <255017.c1751951997@nixpkgs.nixlore.dev>
In-Reply-To: <255017@nixpkgs.nixlore.dev>
References: <255017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255017#issuecomment-1751951997
X-GitHub-Login: rndmono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mibmo, thank you for for your work on this! I'd really love to be able to build Zephyr-applications on NixOS.
I did a checkout of this PR (a34b83d064ea06d5100df50cd3f6d4a0acce2017), and could build the package. But when running e.g. aarch64-zephyr-elf-gcc, I'd get a segmentation fault, and `strace` would show the following:
```
> strace ./arm-zephyr-eabi-gcc-12.2.0
execve("./arm-zephyr-eabi-gcc-12.2.0", ["./arm-zephyr-eabi-gcc-12.2.0"], 0x7ffee560fce0 /* 80 vars */) = -1 ENOENT (No such file or directory)
strace: exec: No such file or directory
+++ exited with 1 +++
```
I think the ELF files require some patching, since they expect an interpreter in `/lib64/`:
```
> file ./arm-zephyr-eabi-gcc-12.2.0
./arm-zephyr-eabi-gcc-12.2.0: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 3.2.0, BuildID[sha1]=682c2df417b995c9409e352a15d59632f76b70ed, stripped
```
Fortunately, I was able to get things running by applying the following:
```
diff --git a/pkgs/development/embedded/zephyr-sdk/default.nix b/pkgs/development/embedded/zephyr-sdk/default.nix
index 60a04c5c3ce1..2eac852b01de 100644
--- a/pkgs/development/embedded/zephyr-sdk/default.nix
+++ b/pkgs/development/embedded/zephyr-sdk/default.nix
@@ -1,12 +1,20 @@
 { lib
 , stdenv
 , fetchurl
+, python38
+, autoPatchelfHook
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zephyr-sdk";
   version = "0.16.1";
 
+  nativeBuildInputs = [
+    autoPatchelfHook
+    stdenv.cc.cc
+    python38
+  ];
+
   src = let
     inherit (finalAttrs) version;
   in builtins.getAttr stdenv.hostPlatform.system {
```
And now, the interpreter would be found in `/nix/store/`:
```
> file ./arm-zephyr-eabi-gcc-12.2.0
./arm-zephyr-eabi-gcc-12.2.0: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/905gkx2q1pswixwmi1qfhfl6mik3f22l-glibc-2.37-8/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.2.0, BuildID[sha1]=682c2df417b995c9409e352a15d59632f76b70ed, stripped
```

(`lib`)`python38` and `stdenv.cc.cc` seem to be required for the ZehyrSDK, without them (after adding the `autoPatchelfHook`) the nix would fail to build the package.

With these changes, I could successfully build a Zephyr sample for an nRF-board, flash it to the board, and it worked!
