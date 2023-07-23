From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OrcaSlicer
Date: Sun, 23 Jul 2023 21:17:22 +0000
Message-ID: <239390.c1646961442@nixpkgs.nixlore.dev>
In-Reply-To: <239390@nixpkgs.nixlore.dev>
References: <239390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239390#issuecomment-1646961442
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see a segfault on my end:
```
[2023-07-23 17:16:28.702473] [0x00007fc981955c80] [trace]   Initializing StaticPrintConfigs
add font of HarmonyOS_Sans_SC_Bold returns 1
add font of HarmonyOS_Sans_SC_Regular returns 1
zsh: segmentation fault (core dumped)  orca-slicer
```

Did a `nix flake update` and ended up getting the same issue I was seeing yesterday:
```
[100%] Linking CXX executable orca-slicer
/nix/store/r5x7gyddzwml0h9g7gg7r6zlwpdzc10a-binutils-2.40/bin/ld: cannot find -lcereal: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [src/CMakeFiles/OrcaSlicer.dir/build.make:183: src/orca-slicer] Error 1
make[1]: *** [CMakeFiles/Makefile2:522: src/CMakeFiles/OrcaSlicer.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```

I suspect this is an issue with `cereal`, but am unsure?
