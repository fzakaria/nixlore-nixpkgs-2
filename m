From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlang: update to latest
Date: Mon, 15 May 2023 14:18:00 +0000
Message-ID: <231959.c1547964076@nixpkgs.nixlore.dev>
In-Reply-To: <231959@nixpkgs.nixlore.dev>
References: <231959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231959#issuecomment-1547964076
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got one step further, the v compilation works, but it fails on building the tools

```
this derivation will be built:
  /nix/store/n4wna216320mb7npb1v4xrlx4nbqqs61-vlang-weekly.2023.19.drv
vlang> building '/nix/store/n4wna216320mb7npb1v4xrlx4nbqqs61-vlang-weekly.2023.19.drv'
vlang> unpacking sources
vlang> unpacking source archive /nix/store/rq8s4xv490g36hzqyyhmix7hh72ljxna-source
vlang> source root is source
vlang> patching sources
vlang> configuring
vlang> no configure script, doing nothing
vlang> building
vlang> build flags: SHELL=/nix/store/ywi6kzrk88zl22jvazdnlfaf9rqrj2aq-bash-5.2-p15/bin/bash local=1
vlang> ldd: /bin/ls: $No such file or directory
vlang> Using local vc
vlang> Using local tcc
vlang> gcc  -std=gnu99 -w -o v1.exe /nix/store/2pn7pylgi3lhjjkp64456j5afdlv93r0-source/v.c -lm -lpthread
vlang> ./v1.exe -no-parallel -o v2.exe  cmd/v
vlang> ./v2.exe -nocache -o ./v  cmd/v
vlang> rm -rf v1.exe v2.exe
vlang> Your `tcc` is working. Good - it is much faster at compiling C source code.
vlang> V has been successfully built
vlang> V 0.3.4 a7f84e7
vlang> buildPhase completed in 2 minutes 19 seconds
vlang> installing
vlang> launch_tool vexe        : /nix/store/4m7m7xx2qwvkkyb44csj9ynw3qyzf5fw-vlang-weekly.2023.19/lib/v
vlang> launch_tool vroot       : /nix/store/4m7m7xx2qwvkkyb44csj9ynw3qyzf5fw-vlang-weekly.2023.19/lib
vlang> launch_tool tool_source : /nix/store/4m7m7xx2qwvkkyb44csj9ynw3qyzf5fw-vlang-weekly.2023.19/lib/cmd/
tools/vbuild-tools.v
vlang> launch_tool tool_exe    : /nix/store/4m7m7xx2qwvkkyb44csj9ynw3qyzf5fw-vlang-weekly.2023.19/lib/cmd/
vlang> launch_tool tool_args   : '-v' 'build-tools'
vlang> launch_tool should_compile: true
vlang> Compiling vbuild-tools with: "'/nix/store/4m7m7xx2qwvkkyb44csj9ynw3qyzf5fw-vlang-weekly.2023.19/lib
/v' -skip-unused '/nix/store/4m7m7xx2qwvkkyb44csj9ynw3qyzf5fw-vlang-weekly.2023.19/lib/cmd/tools/vbuild-to
vlang> cannot compile `/nix/store/4m7m7xx2qwvkkyb44csj9ynw3qyzf5fw-vlang-weekly.2023.19/lib/cmd/tools/vbui
ld-tools.v`:
vlang> ==================
vlang> tcc: error: library 'atomic' not found
vlang> ...
vlang> ==================
vlang> (Use `v -cg` to print the entire error message)
vlang>
vlang> builder error:
vlang> ==================
vlang>
vlang> This is a compiler bug, please report it using `v bug file.v`.
vlang>
vlang> https://github.com/vlang/v/issues/new/choose
vlang>
vlang> You can also use #help on Discord: https://discord.gg/vlang
vlang>
vlang>
```
