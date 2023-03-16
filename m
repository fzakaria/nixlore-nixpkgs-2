From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Without `dontStrip = true;`, PE executables have their timestamps updated during build, breaking reproducibility
Date: Thu, 16 Mar 2023 10:11:09 +0000
Message-ID: <221419.c1471662850@nixpkgs.nixlore.dev>
In-Reply-To: <221419@nixpkgs.nixlore.dev>
References: <221419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221419#issuecomment-1471662850
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple .c executable built with a cross mingwW64 stdenv fails to reproduce even with `dontStrip = true` (tested against a current master (dd5e6ec8b7f4c254af594da7f38fb1a5f87e89e5)):

nix-build this
```
let
  pkgs = (import <nixpkgs> { }).pkgsCross.mingwW64;
  inherit (pkgs) stdenv emptyDirectory;
  executableName = "test${stdenv.hostPlatform.extensions.executable}";
in

stdenv.mkDerivation {
  name = "test";
  src = emptyDirectory;
  dontStrip = true;

  postPatch = ''
    cat > test.c <<EOF
    #include <stdio.h>
    int main()
    {
      printf("hello world\n");
    }
    EOF
  '';

  buildPhase = ''
    runHook preBuild
    $CC -c -o test.o test.c
    $CC -o ${executableName} test.o
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp ${executableName} $out/bin
    runHook postInstall
  '';
}
```
Diffoscope output:
```
--- /nix/store/x9vvajmy89y0jgmqzssb4xp4sy0clwx5-test-x86_64-w64-mingw32
+++ /nix/store/x9vvajmy89y0jgmqzssb4xp4sy0clwx5-test-x86_64-w64-mingw32.check
│   --- /nix/store/x9vvajmy89y0jgmqzssb4xp4sy0clwx5-test-x86_64-w64-mingw32/bin
├── +++ /nix/store/x9vvajmy89y0jgmqzssb4xp4sy0clwx5-test-x86_64-w64-mingw32.check/bin
│ │   --- /nix/store/x9vvajmy89y0jgmqzssb4xp4sy0clwx5-test-x86_64-w64-mingw32/bin/test.exe
│ ├── +++ /nix/store/x9vvajmy89y0jgmqzssb4xp4sy0clwx5-test-x86_64-w64-mingw32.check/bin/test.exe
│ │ ├── objdump
│ │ │ @@ -5,15 +5,15 @@
│ │ │
│ │ │  Characteristics 0x226
│ │ │   executable
│ │ │   line numbers stripped
│ │ │   large address aware
│ │ │   debugging information removed
│ │ │
│ │ │ +Time/Date                Thu Mar 16 10:03:47 2023
│ │ │ -Time/Date                Thu Mar 16 10:00:52 2023
│ │ │  Magic                    020b    (PE32+)
│ │ │  MajorLinkerVersion       2
│ │ │  MinorLinkerVersion       40
│ │ │  SizeOfCode               0000000000006e00
│ │ │  SizeOfInitializedData    0000000000002a00
│ │ │  SizeOfUninitializedData  0000000000000c00
│ │ │  AddressOfEntryPoint      00000000000014d0
│ │ │ @@ -26,15 +26,15 @@
│ │ │  MajorImageVersion        0
│ │ │  MinorImageVersion        0
│ │ │  MajorSubsystemVersion    5
│ │ │  MinorSubsystemVersion    2
│ │ │  Win32Version             00000000
│ │ │  SizeOfImage              00011000
│ │ │  SizeOfHeaders            00000400
│ │ │ +CheckSum         00018ed1
│ │ │ -CheckSum         00018e22
│ │ │  Subsystem                00000003        (Windows CUI)
│ │ │  DllCharacteristics       00000160
│ │ │                                   HIGH_ENTROPY_VA
│ │ │                                   DYNAMIC_BASE
│ │ │                                   NX_COMPAT
│ │ │  SizeOfStackReserve       0000000000200000
│ │ │  SizeOfStackCommit        0000000000001000
```
